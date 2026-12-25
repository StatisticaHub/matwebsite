"use client";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { useRef, useState } from "react";

const navigation = [{href:"/subjects",label:"Subjects"},{href:"/tutoring",label:"Tutoring"},{href:"/courses",label:"Courses"},{href:"/learn",label:"Learning Hub"},{href:"/pricing",label:"Pricing"},{href:"/about",label:"About"}];
function HeaderContent({pathname}:{pathname:string}) {
  const [open,setOpen] = useState(false);
  const menuButton = useRef<HTMLButtonElement>(null);
  const loginMenu = useRef<HTMLDetailsElement>(null);
  return <header className="mat2-header" onKeyDown={event=>{
    if(event.key!=="Escape") return;
    if(loginMenu.current?.open){
      loginMenu.current.open=false;
      loginMenu.current.querySelector("summary")?.focus();
      event.preventDefault();
    }else if(open){
      setOpen(false);
      if(menuButton.current?.offsetParent) menuButton.current.focus();
      event.preventDefault();
    }
  }}><a className="mat-public-skip" href="#mat-public-content" onClick={()=>setOpen(false)}>Skip to main content</a><div className="mat2-shell mat2-header-inner">
    <Link href="/" className="mat2-brand" aria-label="My Academic Tutor home"><img src="/logo.png" alt="" width={42} height={42}/><span>My Academic Tutor<small>Learn with understanding.</small></span></Link>
    <button ref={menuButton} type="button" className="mat2-menu-toggle" aria-expanded={open} aria-controls="mat2-nav" onClick={()=>setOpen(!open)}>{open?"Close":"Menu"}</button>
    <nav id="mat2-nav" aria-label="Main navigation" className={`mat2-nav${open?" mat2-nav-open":""}`}>
      {navigation.map(item=><Link key={item.href} href={item.href} aria-current={pathname===item.href||pathname.startsWith(item.href+"/")?"page":undefined} onClick={()=>setOpen(false)}>{item.label}</Link>)}
      <details ref={loginMenu} className="mat2-login"><summary>Login <span aria-hidden="true">⌄</span></summary><div><Link href="/portal/login" prefetch={false}>Student login</Link><Link href="/tutor/login" prefetch={false}>Tutor login</Link></div></details>
      <Link href="/find-a-tutor" className="mat2-primary mat2-header-cta" onClick={()=>setOpen(false)}>Request tutoring</Link>
    </nav>
  </div></header>;
}
export default function Header(){const pathname=usePathname();if(["/admin","/portal","/tutor","/intake","/feedback","/tutor-reference","/email-preferences"].some(p=>pathname===p||pathname.startsWith(p+"/")))return null;return <HeaderContent key={pathname} pathname={pathname}/>;}
