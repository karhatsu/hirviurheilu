module Chrome158ResetFix
  def reset!
    @browser.navigate.to('about:blank')
    @browser.manage.delete_all_cookies
  rescue Selenium::WebDriver::Error::NoSuchWindowError, Selenium::WebDriver::Error::InvalidSessionIdError
    # Browser already closed or window gone
  end
end

Capybara::Selenium::Driver::ChromeDriver.prepend(Chrome158ResetFix)
