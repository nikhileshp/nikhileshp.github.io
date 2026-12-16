require 'feedjira'
require 'httparty'
require 'jekyll'
require 'net/http'
require 'json'
require 'date'

module ExternalPosts
  class ExternalPostsGenerator < Jekyll::Generator
    safe true
    priority :high


    
    
    def generate(site)
      api_key = ENV['NOTION_API_KEY']
      if api_key.nil? || api_key.strip.empty?
        Jekyll.logger.warn "ExternalPosts:", "NOTION_API_KEY env var not set; skipping Notion fetch."
        return
      end

      uri = URI.parse("https://api.notion.com/v1/databases/66e4dc0bf46f480a903408b7725e9ecd/query")
      results = []
      cursor = nil
      # Notion returns at most 100 rows per request; follow next_cursor so
      # older posts are not silently dropped once the database grows past 100.
      loop do
        body = { "sorts" => [{ "property" => "Created time", "direction" => "ascending" }], "page_size" => 100 }
        body["start_cursor"] = cursor if cursor
        request = Net::HTTP::Post.new(uri)
        request.content_type = "application/json"
        request["Authorization"] = "Bearer #{api_key}"
        request["Notion-Version"] = "2022-06-28"
        request.body = JSON.dump(body)

        begin
          response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true, open_timeout: 15, read_timeout: 30) do |http|
            http.request(request)
          end
        rescue => err
          Jekyll.logger.warn "ExternalPosts:", "Notion request failed (#{err.class}: #{err.message}); skipping."
          break
        end

        if response.code != "200"
          Jekyll.logger.warn "ExternalPosts:", "Notion API returned status #{response.code}; skipping. Body: #{response.body[0, 200]}"
          break
        end

        parsed = JSON.parse(response.body)
        results.concat(parsed["results"] || [])
        break unless parsed["has_more"] && parsed["next_cursor"]
        cursor = parsed["next_cursor"]
      end

      results.each do |e|
        begin
          props = e["properties"] || {}
          status = props.dig("Status", "status", "name")
          next if status == "Not started"

          title = plain_text(props.dig("Name", "title"))
          if title.empty?
            Jekyll.logger.warn "ExternalPosts:", "Skipping untitled Notion entry #{e["url"]}"
            next
          end

          path = e["url"]
          doc = Jekyll::Document.new(
            path, { :site => site, :collection => site.collections['posts'] }
          )
          authors = plain_text(props.dig("Authors", "rich_text"))
          doc.data['external_source'] = authors unless authors.empty?
          doc.data['feed_content'] = e["url"]
          created = props.dig("Created time", "created_time") || e["created_time"]
          doc.data["date"] = Time.parse(created)
          doc.data["tags"] = (props.dig("Topics", "multi_select") || []).map { |t| t["name"] }
          doc.data['title'] = "Paper Summary: " + title

          abstract = plain_text(props.dig("Abstract", "rich_text"))
          unless abstract.empty?
            if abstract.length > 381
              doc.data['description'] = "<u><b>Abstract:</b></u> <small>" + abstract.slice(0, 380) + "...</small>"
            else
              doc.data['description'] = "<u><b>Abstract:</b></u> <small>" + abstract + "</small>"
            end
          end
          doc.data['redirect'] = e["url"]
          site.collections['posts'].docs << doc
        rescue => err
          Jekyll.logger.warn "ExternalPosts:", "Skipping #{e["url"]}: #{err.class}: #{err.message}"
        end
      end
      
      # if site.config['external_sources'] != nil
      #   site.config['external_sources'].each do |src|
      #     p "Fetching external posts from #{src['name']}:"
      #     xml = HTTParty.get(src['rss_url']).body
      #     feed = Feedjira.parse(xml)
      #     feed.entries.each do |e|
      #       p "...fetching #{e.url}"
      #       slug = e.title.downcase.strip.gsub(' ', '-').gsub(/[^\w-]/, '')
      #       path = site.in_source_dir("_posts/#{slug}.md")
      #       doc = Jekyll::Document.new(
      #         path, { :site => site, :collection => site.collections['posts'] }
      #       )
      #       doc.data['external_source'] = src['name'];
      #       doc.data['feed_content'] = e.content;
      #       doc.data['title'] = "#{e.title}";
      #       doc.data['description'] = e.summary;
      #       doc.data['date'] = e.published;
      #       doc.data['redirect'] = e.url;
      #       site.collections['posts'].docs << doc
      #     end
      #   end
      # end
    end

    private

    # Joins every segment of a Notion rich_text/title array; "" when absent.
    def plain_text(segments)
      return "" unless segments.is_a?(Array)
      segments.map { |seg| seg["plain_text"].to_s }.join.strip
    end
  end

end
