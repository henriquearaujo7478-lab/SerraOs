export default {
  fetch(request) {
    const path = new URL(request.url).pathname;
    const headers = {
      'Access-Control-Allow-Origin':'*',
      'Access-Control-Allow-Methods':'GET, HEAD, OPTIONS',
      'Access-Control-Allow-Headers':'Content-Type, Accept, X-Requested-With',
      'Content-Type':path.endsWith('.json')?'application/json; charset=utf-8':'text/html; charset=utf-8'
    };
    if (request.method === 'OPTIONS') return new Response(null,{status:204,headers});
    if (!['GET','HEAD'].includes(request.method)) return new Response(null,{status:405,headers});
    const body = pages[path === '/index.html' ? '/' : path];
    if (typeof body !== 'string') return new Response(null,{status:404,headers});
    return new Response(request.method==='HEAD'?null:body,{headers});
  }
}
