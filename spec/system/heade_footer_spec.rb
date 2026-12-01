# frozen_string_literal: true

RSpec.describe 'header and footer', type: :system, js: true do
  it 'shows the system name in the footer' do
    visit '/'
    expect(page).to have_content('ORCID@Princeton')
  end

  it 'shows the version in the footer' do
    visit '/'
    expect(page).to have_content('Version: ')
  end

  it 'shows the accessibility and diversity links in the footer' do
    visit '/'
    expect(page).to have_link "Accessibility", href: "https://accessibility.princeton.edu/help"
    expect(page).to have_link "Diversity & Non-Discrimination", href: "https://inclusive.princeton.edu/about/our-commitment-equal-opportunity-and-non-discrimination"
  end 
end
