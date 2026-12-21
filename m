Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882936;
	b=4bvk+IHRXR/9SWj3HNVMLEwcc/gnFy3kpB4n0q2ywSJf3B/GriZ0bOjSNNRkVBtMGb1b
	 5Zgm5CkPOed4wSEz0PZaJRhgceOj4WIwVy+XbMfMvwFG7y0DsFglp7kbs6rIBbsoRVnC9
	 GBOtr9CJapbhTen/KthVCNHuhuCYNVoirW3wB7r8ud+vVMkEdkiWvoyAnh3P3uniCP7h9
	 tem71edI7Sq44gsb48JiaUe+/SzHty9AuFVWB4XhslteqJouUkJ2SnShvgeo8w6ALpDCZ
	 GtxyOqM33NwEEzjHxAsyjT9cUckroKnRfp70lcdOfabv+7QAiJRngLJDKELnOP/5r7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=v5X8PK0ZiWZEw/h+6rAApMP/YjG9+lB1TFhrGrg9LmI=;
	b=Vj1EgOjQ2zN93mhdAuCK/oOqDn++e0abFPjrczTpnpWeS5KHxLOF77QfGFhtdiFCgktY
	 JAtvadTRNI6lbk6LeyY3uIMea8J5u+ouiOHQqjtlWC+PDnLTsfckC/xMJ4SDbD3HslWF8
	 9AEdrKevlDDTdJIJUvnF2YBOlgavxtG45LL33yUSooJDLf169QfkGgGZ/qCczy2tjVg25
	 jmAL+7EVAIWFLB8x3Q2XxYCH9bipGL9Pl3VVhbJGXZoQDtFiDYxyj+pdA7rBVgh73gCXF
	 rgu62oAfW+xy0vWYn7q1Yky9i1z1HcV3duzpnKA8F2Pt61XscZQk6z6Eu/+yEG+hSkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qQdjQp1A;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEFA606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 19:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BEFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qQdjQp1A
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so1121105e9.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 11:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797882934; x=1798487734; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=v5X8PK0ZiWZEw/h+6rAApMP/YjG9+lB1TFhrGrg9LmI=;
        b=qQdjQp1AhdD2NicUW7jTQBkTQLXtV0sP908LLx3bpo8aweRMQLMLyYM9Mpmmb+vyT6
         XDB4Rl4d4IV1tTBalx8F04cTDrAthnDd+dCYg0I5vFsS9tQ9k4H/G/RofwUkS/J2FNWh
         RKtXtYGo9/TfoJV/T07R8jICDvWJSCVLv4L90=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882934; x=1798487734;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5X8PK0ZiWZEw/h+6rAApMP/YjG9+lB1TFhrGrg9LmI=;
        b=fud4wvQ8iKlUT2cmNsAK9PatNB9848DZ3HOcePWGUWV68JnYdhpaPZHHMUVLON+X8r
         IIhlPfPBErOazekwB9pcShw26jakwCtQ5q2//oJIuLeXcO3rBWQCJ/yasg+uiq8fNO8E
         0GRuVQwBSf4cTxQW/bsinwsFcSJ3D8hG+pW78HWVdbYgMsKbnNIM0Dhb2BqWWkYeWNyC
         T1Ct64mqKv045gA5n1HNnil6OnG7FO6MAyyu1xa6OLejGVPot7fKXGq7KV+UsMErCIMf
         +oZ3NK9Jz3FFM6VmniDO2KQPjGegCwyjTBgLnPNJoDA6nMDMqlDXp/qa1SyDALximKdd
         hVeQ==
X-Gm-Message-State: AB4q+uFuk2272KMgKq6ReEswOM8LKcak6kUtbIWbIXm4mM7YdeSPnLIU
	7XhDHK3TAKm6qR6lxtBNerVHrTXboh/GfwY6KuVzzO/KGBgLo5Avfa46AVMf/hGf4JmbqoOTWy0
	oRB3K+g8=
X-Gm-Gg: AZFdTZf5EAtDh4W0gZnb++albw7J+6318rBxyh5OIYbybVLBMEw7c2HYjudjHjfvonR
	9mQLBCBUy9SgSL6zlHKSkKl8WWUhM1gDIs/VTiJtUIZRKjM50OIpyRv0QlC94sacxHcz3l9B5M9
	hRdKCAQugXNsiovmHe9awd6BAaXRYQo2L7J4nO/oMxE5wJKqn8Y2LHoMd920CEwCOPOteh2VQWo
	pyEng03gl5vNXIff1IymjZhowGcR9bHwkxLb4mqbdXS2xQI/sT+Ad+1SWqzcL7BO75E9IPUpwe5
	y3CxxzInnTpuW0yG31zbpsVyLHXl22Y4XTZFHN6EoDHkZHroTV+YIKVaHDcVjdCNnHgaay2MSRH
	W8js2Na4pMpdrWsZgqr2TWJv0gxYCPMg5AU7Wv2b9nS6yA0OzgGt2ZWcqgLiNHgTll5eGERDue2
	jjBwaIU6OvSBQoHb8fDaJNWUUFoeHnF4D+R86WQh5geFPnsc0qfxZ14KGq4ekUfi3KceChs2ri1
	isYMqDlzYFvMlyhrJYonR5UtTc+QfoUdtYOHnR4jl8enPZWcsVlenivf2ZhipTiKjDg/nAvHL+J
	RusAmjPCgT7LtXCTOITU0M/TCHdpB32q/ovzRIIj25tb5AyZJ+dJ4uZgp9qrDN7LrWEjI2rZWon
	Nevqshg6TC27RMe2R4VkjxlxXXOGQgXoPt95+9H7gtxCz8LoSWlezOqRFvQGQTG8mPOtF86kCxQ
	DDKIp1c78ftv2dZs9xNn+bkMeXQ3Lgss8WB+oe+VfXM7YKqpvZPEGvqKfBpGGgtKMAuasFSRiTv
	3RnA7QpbA==
X-Received: by 2002:a05:600d:f:b0:4bd:b317:22e5 with SMTP id 5b1f17b1804b1-4bdb31724cdmr107000935e9.3.1797882933769;
        Mon, 21 Dec 2026 11:55:33 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm219896215e9.15.2026.12.21.11.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:55:33 -0800 (PST)
Date: Mon, 21 Dec 2026 19:55:28 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-s390@vger.kernel.org, kernel-team@meta.com,
	Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH v5 3/5] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <aymEMILQVNwoKht0@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
 <212de1ec48fba19e9e4ecad374fd2fdbe263ec7d.1797787473.git.chris@chrisdown.name>
 <sashiko-outbox-282073@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-282073@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>Although CONFIG_MSEAL_SYSTEM_MAPPINGS depends on 64BIT so the branch is
>dead at runtime, this violates the mk_vma_flags() bounds contract and can
>trigger -Warray-bounds warnings or static-analysis failures on 32-bit.

Right, it's dead code on 32-bit, and neither GCC nor clang warns about it
on i386 even with -Warray-bounds forced on. Still, mm.h is clear that a
bit the bitmap can't hold shouldn't go to mk_vma_flags() at all, so when I
resend I'll add a VMA_SEALED mask next to VM_SEALED and use that instead.
