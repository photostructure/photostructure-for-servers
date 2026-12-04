/**
 * Copyright © 2026, PhotoStructure Inc. All rights reserved.
 *
 * BY USING THIS SOFTWARE, YOU ACCEPT ALL OF THE TERMS IN
 * https://photostructure.com/eula
 * IF YOU DO NOT ACCEPT THESE TERMS, DO NOT USE THIS SOFTWARE
 */
import{C as e,D as t,O as n,Q as r,U as i,i as a,k as o,t as s,tt as c,vt as l,w as u,x as d,xt as f}from"./SvgIcon.js";import{t as p}from"./DropDown.js";var m={key:0,class:`account-menu`},h={class:`details`},g=[`value`],_=o({__name:`AccountMenu`,props:{ownerCsrfToken:{},ownerEmail:{}},setup(o){let _=o,v=_.ownerCsrfToken??a(),y=_.ownerEmail??document.body.dataset.ownerEmail,b=r(`signOutForm`);function x(){b.value.submit()}return(r,a)=>l(v)==null?e(``,!0):(i(),u(`span`,m,[n(p,{title:`Account`,icon:`account_circle`},{dropdown:c(()=>[d(`a`,{onClick:x},[n(s,{icon:`logout`}),d(`span`,null,[a[0]||=t(`Sign out `,-1),d(`div`,h,f(l(y)),1)])])]),_:1}),d(`form`,{ref_key:`signOutForm`,ref:b,action:`/logout`,method:`post`,hidden:``},[d(`input`,{type:`hidden`,name:`_csrf`,value:l(v)},null,8,g)],512)]))}});export{_ as t};