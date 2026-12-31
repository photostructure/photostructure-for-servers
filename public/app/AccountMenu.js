/**
 * Copyright © 2026, PhotoStructure Inc. All rights reserved.
 *
 * BY USING THIS SOFTWARE, YOU ACCEPT ALL OF THE TERMS IN
 * https://photostructure.com/eula
 * IF YOU DO NOT ACCEPT THESE TERMS, DO NOT USE THIS SOFTWARE
 */
import{C as e,D as t,O as n,Q as r,St as i,U as a,i as o,k as s,t as c,tt as l,w as u,x as d,yt as f}from"./SvgIcon.js";import{t as p}from"./DropDown.js";var m={key:0,class:`account-menu`},h={class:`details`},g=[`value`],_=s({__name:`AccountMenu`,props:{ownerCsrfToken:{},ownerEmail:{}},setup(s){let _=s,v=_.ownerCsrfToken??o(),y=_.ownerEmail??document.body.dataset.ownerEmail,b=r(`signOutForm`);function x(){b.value.submit()}return(r,o)=>f(v)==null?e(``,!0):(a(),u(`span`,m,[n(p,{title:`Account`,icon:`account_circle`},{dropdown:l(()=>[d(`a`,{onClick:x},[n(c,{icon:`logout`}),d(`span`,null,[o[0]||=t(`Sign out `,-1),d(`div`,h,i(f(y)),1)])])]),_:1}),d(`form`,{ref_key:`signOutForm`,ref:b,action:`/logout`,method:`post`,hidden:``},[d(`input`,{type:`hidden`,name:`_csrf`,value:f(v)},null,8,g)],512)]))}});export{_ as t};