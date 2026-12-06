# frozen_string_literal: true

require "spec_helper"

RSpec.describe "Built site output" do
  it "has generated key pages" do
    expect(SITE_DIR.join("index.html")).to exist
    expect(SITE_DIR.join("learn/rules/index.html")).to exist
    expect(SITE_DIR.join("learn/getting-started/index.html")).to exist
    expect(SITE_DIR.join("learn/first-match/index.html")).to exist
    expect(SITE_DIR.join("learn/gameplay-assurance/index.html")).to exist
    expect(SITE_DIR.join("tools/battle-calculator/index.html")).to exist
  end

  it "renders the homepage conversion headline and primary CTAs" do
    doc = parse_site_html("index.html")

    expect(doc.at_css("h1")&.text).to include("A Card Duel With Zero Luck.")
    expect(doc.text).to include("Phalanx Duel is a free two-player game")
    expect(doc.text).to include("Four suits, two jobs")
    expect(doc.text).to include("First Match Walkthrough")
    expect(doc.text).to include("Combat Lab")
  end

  it "renders the rules page scannable sections" do
    html = read_site_file("learn/rules/index.html")

    expect(html).to include("Rules Summary")
    expect(html).to include("How the Suits Work")
    expect(html).to include("The Cascade")
  end

  it "keeps global accessibility landmarks on key pages" do
    [
      "index.html",
      "learn/rules/index.html",
      "learn/getting-started/index.html",
      "learn/first-match/index.html"
    ].each do |page|
      doc = parse_site_html(page)

      expect(doc.at_css("a.skip-link")&.[]("href")).to eq("#main"), page
      expect(doc.at_css("main#main")).not_to be_nil, page
      expect(doc.at_css("header")).not_to be_nil, page
      expect(doc.at_css("footer")).not_to be_nil, page
    end
  end

  it "keeps the designer voice on public pages (see STYLE_GUIDE.md section 7)" do
    banned = /operative|briefing|debrief|killzone|initialize|kinetic|geometric consequence/i
    pages = %w[
      index.html
      learn/getting-started/index.html
      learn/rules/index.html
      learn/first-match/index.html
      faq/index.html
      about-phalanx/index.html
      contribute/index.html
      guide/index.html
      competitive/index.html
      status/index.html
      support/index.html
      learn/foundations/index.html
      learn/analytical-mastery/index.html
      mastery/mastery/index.html
      tools/battle-calculator/index.html
    ]
    pages.each do |page|
      body = parse_site_html(page).at_css("main")&.text.to_s
      expect(body).not_to match(banned), "#{page} uses old-voice wording: #{body[banned]}"
    end
  end
end
