///|
test "basic_url" {
  let a = "http://localhost:5173/abcd"
  assert_eq(@url.parse(a), @url.Url::{
    protocol: Http,
    host: "localhost",
    port: Some(5173),
    path: "abcd",
    query: None,
    fragment: None,
  })
  assert_eq(@url.parse("https://example.com"), @url.Url::{
    protocol: Https,
    host: "example.com",
    port: None,
    path: "",
    query: None,
    fragment: None,
  })
  assert_eq(@url.parse("https://example.com/"), @url.Url::{
    protocol: Https,
    host: "example.com",
    port: None,
    path: "",
    query: None,
    fragment: None,
  })
  assert_eq(@url.parse("https://example.com/path1/path2"), @url.Url::{
    protocol: Https,
    host: "example.com",
    port: None,
    path: "path1/path2",
    query: None,
    fragment: None,
  })
  assert_eq(
    @url.parse("https://example.com:8080/path/to/somewhere?query#fragment"),
    @url.Url::{
      protocol: Https,
      host: "example.com",
      port: Some(8080),
      path: "path/to/somewhere",
      query: Some("query"),
      fragment: Some("fragment"),
    },
  )
  assert_eq(
    @url.parse(
      "https://example.com:8080/path/to/somewhere?key=value&key2=value2#fragment",
    ),
    @url.Url::{
      protocol: Https,
      host: "example.com",
      port: Some(8080),
      path: "path/to/somewhere",
      query: Some("key=value&key2=value2"),
      fragment: Some("fragment"),
    },
  )
}

///|
test "special url" {
  assert_eq(@url.parse("localhost:8080/abcd"), @url.Url::{
    protocol: Other(""),
    host: "localhost",
    port: Some(8080),
    path: "abcd",
    query: None,
    fragment: None,
  })
}

///|
test "no_port" {
  assert_eq(
    @url.parse("https://example.com/path/to/somewhere?query#fragment"),
    @url.Url::{
      protocol: Https,
      host: "example.com",
      port: None,
      path: "path/to/somewhere",
      query: Some("query"),
      fragment: Some("fragment"),
    },
  )
}

///|
test "no_query" {
  assert_eq(@url.parse("https://example.com:8080/path/to/somewhere#fragment"), @url.Url::{
    protocol: Https,
    host: "example.com",
    port: Some(8080),
    path: "path/to/somewhere",
    query: None,
    fragment: Some("fragment"),
  })
}

///|
test "no_fragment" {
  assert_eq(@url.parse("https://example.com:8080/path/to/somewhere?query"), @url.Url::{
    protocol: Https,
    host: "example.com",
    port: Some(8080),
    path: "path/to/somewhere",
    query: Some("query"),
    fragment: None,
  })
}
