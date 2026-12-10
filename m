Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862788;
	b=sg/rCGo9xRp7Ak+nRNVuWWkhztxZICW+LEju6lEulBeWh8zzRyr0BxYa0/lnJPhtgio/
	 MbO2Req5giJaGIJvyPaJr7xuJQEmMRaVRhQbGENn7DWqEkdnqZ8JBxyZJ5EubRayTAE6A
	 9yChv6ON4XUskEAfzVFf4/nbgHyuUecJjRl6eA8MGibS5lDDOGGE4kX79CHZHQkdljzZs
	 SPIs88ab+Ab0MMey8zkQa/QGHuaiq2JrqWW2fC16Nlbc1xiYgZ3uZIShAEurAoNDkEWWc
	 42VBfJjpLn+7/o7FzqJb5a7v8jtJ99dXcpSmaMXyZ195INXDODktAjZgM7KGqmZdWHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=j2BlF3nvwxyhE9QQeOVbXNWG036+QY4z51etXsC2vP8=;
	b=cEnh4pBLIa8aT1GJx7TpaiuzKwVywybtrK3x1g0+wAqV6zvtgThGXoz/8ieyWJluWeyY
	 XA2IheTAyk2orVBLJf9kFUpVv2zzmWXxuggQyOGDxcoAqAm5I8APqjlpA0BvuuqgP4ej4
	 nKZTysd0LY0HvWL1IpD5eJwSb+frmzTvue7Nk2o5wFqb0r/6hyaPX6NQIpj1a81xTc4rm
	 geoIp2RsvrkMLk/i1vIbH9vhjalTsqeIQoYUO4LpKY/vJp4VExO+JhJJOHZrWDaYyB7JJ
	 2nACKDbLK8KtwrIfWsezOA5UHi0te96mYgYMcu3Z2B9E0r6JCBRfe+S7AQTZ5skAvQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="irVw/n4K";
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BDC606A698
	for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 00:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BDC606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=irVw/n4K
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-679a2b5fe87so1443717d50.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 16:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862787; x=1797467587; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j2BlF3nvwxyhE9QQeOVbXNWG036+QY4z51etXsC2vP8=;
        b=irVw/n4KLwCk1ta4IZHOFFGY2AacA8eiEL6qW2dyXyppYbCWRkQCZ3j0yFXkcUHi9R
         SPEZm7HAjqMvDCFR7cRU8uPpyqTN9oIrZn8ssW06Pwb/x/y5YfZNxWLARs091nCr6u5b
         L25FBQrdocSa37j6/XtazUszZT8uvvVduXV9Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862787; x=1797467587;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j2BlF3nvwxyhE9QQeOVbXNWG036+QY4z51etXsC2vP8=;
        b=KA6cCmMw/9klEUGlM8O+pNEaRfuKI99hwKT8E6b3yxbCA/W6uQAX2v8lwCMaHMR9Wq
         OMElhoFQ5RFaKb7QkSP/Rv6sUWT3g7aee54d9yJL5Oo33T4UxfpAZMXHUhABQNao4IVC
         2mkD8Jkg+qGuawn1xgUmsUI2Cz5dwsUfn0MdbqiTxNUfqLkBNoa1D+RjPETIsHJDt5Xc
         PL1r9XS1DRAu0OkzijdU1pVKOwY2/PJ2PW+IYNnOBipd7F09S23M5Dl+okFIESgAMH4f
         1UQDrfcick8eTLp0s9wg4WS+hA7tKQ3ki/DDyZ8qLrubs2ErNObTFo2/EbgkDVOyb5h1
         IuEg==
X-Gm-Message-State: APuU4Z/8qJt4kI7okdfhk51l4Cm0k0DVRXsVpLWTRNY+fekLSbqbTVSn
	pJH9xJyLi06tv/ykQPBhijMwV1eQ81WOrOq7GOveo/oNlQoA5C6SAxlmN5tSKiLgFMI1O4XgMWQ
	4H0GE9r9r1GTzq+c=
X-Gm-Gg: AZFdTZfDxg6PKNiRYcJLeXacmxO0dhYUulII7X/dDMopKOy+Msv9z1YT8nMIode/pEe
	aRBmDmLP1uZWNsvfIhNKJEtyVtQyKFfK943OCFn8BikuV4RCB4il0K2i4FEieG6KkDWR2qA5gLX
	H0ZZhd68G/evoCl7lJL4c/VurIlJTRls9ClsuPGV58iVxkmR4G7LlphJ9PYA/3irNsgIBWsDS2S
	7SVuH7fEpRczwvIIDUtiCaFXtNdTasOT0x388Yt1U+jKJin/2o5jclfrwrobZKz69MXxoC4Yvt/
	LZ2s/l/ZSR28Df6oL5N1H0N4skUSBIHUjX/ADCyeTx9OVWs1Zv3T0wF4/tOIh77UMfwGHN9ntYH
	2/CHIlvnwkcSM5+ex0uX4WlEXruxGMGVmeA0PSWdl7pFkmRHmnWDdHpokdGQMP5sRAJKBX041dd
	G7o002MY4yG9FnifGWCnBB4BY6KVkQbW+Bh2CxmC5n5TJIxvktWTqKXB2idDb95Be0IP+jnTBtY
	YGp17/FYxVAsfbdgVe1WByAGjipUktOKeV9TzLC23UV7MnsWxPRba6DkpuX1+Yq9cpEwSNEjs1K
	hEd3UEjui7giWD2BkFwLIsS59I6bS5TVCPGzA+CfuuXVJMDZnW8VhjTpPOWpDI7T8TOXhKipup9
	g9PCTw4tQzqFpON4R8wkSioi85N0sTEAj6xqaFpq/GwajuT6GnpHVBGEACZ9IJp9tmlIf7eJ/VK
	fvolc+wklEtB9hBojVBIbcIuMfnhy4CfDRfbdcqEuSwGxg+/HO5XcdaOkAv3t5vk4SQPuInqKPF
	3KZI8OvPcMdtUsvLEY=
X-Received: by 2002:a05:690e:12c1:b0:67d:ac2c:4002 with SMTP id 956f58d0204a3-6802da8cbc1mr1610083d50.52.1796862787383;
        Wed, 09 Dec 2026 16:33:07 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm17441167b3.36.2026.12.09.16.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:06 -0800 (PST)
Date: Wed, 09 Dec 2026 19:33:04 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 x86@kernel.org, linux-s390@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
In-Reply-To: <sashiko-outbox-257990@kernel.org>
References: <cover.1796692823.git.chris@chrisdown.name>
 <2541b1f4ed333c38072c7f25823e039bb3de9ea6.1796692823.git.chris@chrisdown.name>
 <sashiko-outbox-257990@kernel.org>
Message-ID: <axnzQEhZXRQkQPEF@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sashiko-bot@kernel.org writes:
>As reported by Lorenzo Stoakes (ARM) on v1 [1], should
>config MSEAL_SYSTEM_MAPPINGS be moved from security/Kconfig to mm/Kconfig?

Yes, that's still planned. It's left out of this version to keep the
series down to the core (as the v3 changelog says), and will follow
separately. The same goes for the identical comment on patch 4.

Cheers,
Chris
