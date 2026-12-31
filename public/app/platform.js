/**
 * Copyright © 2026, PhotoStructure Inc. All rights reserved.
 *
 * BY USING THIS SOFTWARE, YOU ACCEPT ALL OF THE TERMS IN
 * https://photostructure.com/eula
 * IF YOU DO NOT ACCEPT THESE TERMS, DO NOT USE THIS SOFTWARE
 */
import{A as e,j as t,t as n}from"./Lazy.js";import{W as r}from"./Array.js";var i=e(`viewer`,`editor`,`admin`);function a(e){return`role-`+e}var o=n(()=>r(globalThis?.navigator?.userAgent));function s(e){return!0===document?.body?.classList?.contains(e)}var c=t(()=>s(`electron`));t(()=>s(`linux`));var l=t(()=>s(`mac`));t(()=>s(`win`));var u=t(()=>s(`ipad`)||s(`safari`)||s(`iphone`)),d=t(()=>s(`ipad`)||s(`safari`)&&!s(`iphone`)&&navigator?.maxTouchPoints>1?(document?.body?.classList?.add(`ipad`),document?.body?.classList?.remove(`mac`),!0):!1);function f(){return s(a(i.admin))}function p(){return s(a(i.editor))||f()}function m(){return s(`enable-archive`)}function h(){return s(`enable-remove`)}function g(){return s(`enable-delete`)}function _(){return s(`enable-bulk-select`)}function v(){return{bulkSelect:_(),archive:m(),remove:h(),trash:g()}}function y(){return s(`enable-sign-in`)}function b(){return s(`enable-mobile-apps`)}var x=t(()=>/\bmacintosh\b|mac os x/i.exec(o())!=null);export{g as a,y as c,u as d,c as f,o as h,m as i,d as l,x as m,v as n,b as o,l as p,p as r,h as s,s as t,f as u};