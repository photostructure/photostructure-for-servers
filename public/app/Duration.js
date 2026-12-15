/**
 * Copyright © 2026, PhotoStructure Inc. All rights reserved.
 *
 * BY USING THIS SOFTWARE, YOU ACCEPT ALL OF THE TERMS IN
 * https://photostructure.com/eula
 * IF YOU DO NOT ACCEPT THESE TERMS, DO NOT USE THIS SOFTWARE
 */
import{S as e,b as t}from"./Array.js";import{E as n,_ as r,b as i,i as a,v as o,w as s}from"./Lazy.js";var c=[{ms:n,s:`y`},{ms:s,s:`w`},{ms:a,s:`d`},{ms:r,s:`h`},{ms:o,s:`m`},{ms:i,s:`s`},{ms:1,s:`ms`}];function l(e){let t=Math.abs(e),[i,c]=t<36e5?[`minute`,o]:t<864e5?[`hour`,r]:t<2592e6?[`day`,a]:t<48384e5?[`week`,s]:t<473364e5?[`month`,n/12]:[`year`,n],l=Math.max(1,Math.round(t/c))*Math.sign(e||1);return new Intl.RelativeTimeFormat(`en`,{numeric:`auto`}).format(l,i)}function u(n,r={}){if(!e(n))return``;if(n===0)return`0`;if(!t(n))return`-`+u(Math.abs(n),r);let{units:i,sep:a=``,suffix:o}=r,s=[],l=c.findIndex(e=>e.ms<=n);if(l===-1)return``;let d=i==null?c.length:l+i;for(let e of c.slice(l,d)){let t=Math.floor(n/e.ms);n-=t*e.ms,t>0&&s.push({n:t,s:e.s})}if(s.length===0)return``;let f=s.map(e=>e.n+e.s).join(a);if(o==null)return f;let p=s[s.length-1].n;return f+` `+(p===1?o.singular:o.plural)}export{l as n,u as t};