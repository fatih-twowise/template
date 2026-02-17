enum HttpType {
  get('GET'),
  post('POST'),
  put('PUT'),
  delete('DELETE'),
  patch('PATCH');

  final String type;
  const HttpType(this.type);
}
