"use client";

import Link from "next/link";
import Image from "next/image";
import { useSession } from "next-auth/react";
import NavItems from "@/components/NavItems";
import UserMenu from "@/components/auth/UserMenu";
import { Button } from "@/components/ui/button";

const Navbar = () => {
    const { data: session } = useSession();

    return (
        <nav className="navbar">
            <Link href="/">
                <div className="flex items-center gap-2.5 cursor-pointer">
                    <Image
                        src="/images/logo.svg"
                        alt="logo"
                        width={46}
                        height={44}
                    />
                </div>
            </Link>
            <div className="flex items-center gap-8">
                <NavItems />
                {!session ? (
                    <Link href="/sign-in">
                        <Button className="btn-signin">Sign In</Button>
                    </Link>
                ) : (
                    <UserMenu />
                )}
            </div>
        </nav>
    )
}

export default Navbar
