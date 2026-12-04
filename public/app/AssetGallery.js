/**
 * Copyright © 2026, PhotoStructure Inc. All rights reserved.
 *
 * BY USING THIS SOFTWARE, YOU ACCEPT ALL OF THE TERMS IN
 * https://photostructure.com/eula
 * IF YOU DO NOT ACCEPT THESE TERMS, DO NOT USE THIS SOFTWARE
 */
import{G as e,S as t,U as n,_ as r,b as i,k as a,vt as o,w as s,yt as c}from"./SvgIcon.js";import{O as l}from"./Spinner.js";import{M as u,a as d,i as f,m as p,o as m,p as h,v as g}from"./NavMenuButton.js";var _=a({__name:`AssetGallery`,props:{assetIds:{},page:{},active:{type:Boolean},sample:{type:Boolean},context:{},returnTo:{}},setup(a){let _=a,v=m(),{thumbSize:y,thumbFit:b,viewportWidth:x,contentWidth:S}=l(v),C=g(),w=i(()=>_.active&&!C.isOpen),T=i(()=>p({viewportWidth:x.value,contentWidth:S.value,padding:h[_.page],minTileWidth:d(y.value)})),E=i(()=>[`gallery`,_.sample===!0?`sample`:`leaf`,y.value]);return(i,l)=>(n(),s(`div`,{class:c(E.value)},[(n(!0),s(r,null,e(a.assetIds,e=>(n(),t(f,{key:o(b)+`:`+o(u)(e),id:e,lazy:!0,active:w.value,context:a.context,"return-to":a.returnTo,"tile-width":T.value.tileWidth,sizes:T.value.sizes},null,8,[`id`,`active`,`context`,`return-to`,`tile-width`,`sizes`]))),128))],2))}});export{_ as t};