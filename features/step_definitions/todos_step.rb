Given('create a todo title: {string}') do |title|
  @todo = Todo.create!(title: title)
end

Given('user come to see page') do
  Todo.create(title: "fixed title")
  visit root_path
end

When('user create todo') do
  find("[data-test-id='form']").set("Hello")
  find("[data-test-id='submit']").click
end

Then('user can see {string}') do |text|
  expect(find("[data-test-id='todo_#{Todo.find_by(title: "#{text}").id}']")).to have_content(text)
end

When('user update todo completed') do
  find("[data-test-id='checkbox_#{@todo.id}']").click
end

Then('user can see {string} on checkbox') do |text|
  expect(find("[data-test-id='checkbox_#{@todo.id}']").value).to eq(text)
end

When('user click delete todo button') do
  find("[data-test-id='delete_btn_#{@todo.id}']").click
end

Then('user cannot see {string}') do |text|
  expect(page).not_to eq(text)
end
