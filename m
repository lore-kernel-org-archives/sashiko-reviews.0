Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977575;
	b=hUpFU+Kd0JiGA1F1Z8gsetrQ5aH8XIimld+OD0SleYCtzMR2s7+O4nj4HhWHX90QuxGV
	 2qAWwjlYmZB2GK1QC2oKcSTEe3Ax+yC+EuWgVhNwMj4OXw+ucdbYozCeVUTjl5BEjwFoK
	 2+JsTJnQK6ImWBSuhNEFGaXoeJLdgnirOF4HykCad1sC/glyDpdkdErN21ynqFUfztV9Z
	 hcXkVilw6zBjxsUyk23aWjFTQtmdfPUll3Z4XbZR9fk3zSj751HUHY97IaWXAE57xG0Tc
	 JFTTadsL05XJFyab2ZVFuiHtdjYCX6m9wbUpd+3LW9VWwvb/Y9/+FnFYpuSKzkZEXpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=mcJ8K3Jl+3rZzHahZs4uf9QzAI6NGKNXSbFgQUzXYaE=;
	b=teVc4upY5rpUdKzp0fS/UZkmJzrRxGNOem8/EoL45r4gqsmbSR0lExCLDdx93pryIyr+
	 YDnamOVKOAQbPtDjGH3+80jtDYar4sHgejhf5Bm3zr1/9/MnG7Aies7KQ8LtUn2p6aZKn
	 LM7n49xE+/MvW3rx6Ilvb4UGhD+5vHFB/EGICwzfsIQ7qd1MkGkowm9aEQtJvyy1KvTRk
	 Om18koiyMqcx1jlhHuMq9OYUUovgEiar1MguZbLMdaJuLF6nmuH5PNcwHfZPt+6KMWk4P
	 /AdTwDrGE2WG8gwAN+tbK2WeKAJfNxssWu+Hm6sILM7N+5z8bDZi/bA2OyjlEwaLLUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=OBXyPqeM;
	arc=none smtp.remote-ip=212.77.101.11
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE547606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 08:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE547606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=OBXyPqeM
Received: (wp-smtpd smtp.wp.pl 2875 invoked from network); 11 Dec 2026 09:26:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796977566; bh=mcJ8K3Jl+3rZzHahZs4uf9QzAI6NGKNXSbFgQUzXYaE=;
          h=From:To:Cc:Subject;
          b=OBXyPqeMuSTIMDqBTKFCZ+e+oJWR0tj6eWYRPV0GndkP3v7y1aRHMGc1Mu2ARGOZc
           NldcGL9VwSxBqE7io2b8XYOoQwJEG81XPhPHnzQ8UpGQ7kdKnqH8+Pn+7H3PiMEZ/W
           FgIVGJDn+NzxM5Z0NWmP6U3td9v2cBuyIdWl3P8rV1vWR4ABTo5AAe1G4vPisqWZND
           BaF20ADbFm1EWAxIN3uU4JYU+wLS6y8NBvGCBlLvaR9/YsSEl8gRpsVYD4KTDHc/gA
           COt6kLNJ2KR1gFxwRr/9Q62u7GCvO4yzv7UjAU22xlgTfA8EXs/szp3aYQkWXNKz43
           gffqXgqkjxKKQ==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <sashiko-reviews@lists.linux.dev>; 11 Dec 2026 09:26:05 +0100
Date: Fri, 11 Dec 2026 09:26:05 +0100
From: Stanislaw Gruszka <stf_xl@wp.pl>
To: sashiko-reviews@lists.linux.dev
Cc: linux-modules@vger.kernel.org, Sami Tolvanen <samitolvanen@google.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
	Daniel Gomez <da.gomez@kernel.org>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Jordan Rome <linux@jordanrome.com>,
	Viktor Malik <vmalik@redhat.com>, Petr Mladek <pmladek@suse.com>
Subject: Re: [PATCH v4 3/3] module/kallsyms: enable indexed text lookup for
 livepatch modules
Message-ID: <axuznT22qi2Ls16y@wp.pl>
References: <20261211071623.20407-1-stf_xl@wp.pl>
 <20261211071623.20407-4-stf_xl@wp.pl>
 <sashiko-outbox-262792@kernel.org>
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
In-Reply-To: <sashiko-outbox-262792@kernel.org>
X-WP-MailID: f1bddf4f1d5a7235a4fba95c60eb6ad5
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [wYOE]                               

On Fri, Dec 11, 2026 at 07:33:28AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] module/kallsyms: symbol_classify() missing SHN_LORESERVE check
> --
> 
> commit a54c2f6783ec451facedb2b5ac1eadc2f95f887d
> Author: Stanislaw Gruszka <stf_xl@wp.pl>
> 
> module/kallsyms: enable indexed text lookup for livepatch modules
> 
> This commit removes the early livepatch return from symbol_classify() so
> that eligible livepatch core text symbols are indexed for binary search
> while preserving all other livepatch symbols.
> 
> > diff --git a/kernel/module/kallsyms.c b/kernel/module/kallsyms.c
> > index 12239bdd519b2..ccf71ac44d1c8 100644
> > --- a/kernel/module/kallsyms.c
> > +++ b/kernel/module/kallsyms.c
> > @@ -89,17 +89,19 @@ static enum symbol_class symbol_classify(struct module *mod,
> >  {
> >  	const Elf_Shdr *sec;
> >  	enum mod_mem_type type;
> > +	enum symbol_class lp_or_ignored =
> > +		is_livepatch_module(mod) ? SYM_CORE_OTHER : SYM_IGNORED;
> >  
> > -	if (symnum == 0 || is_livepatch_module(mod))
> > +	if (symnum == 0)
> >  		return SYM_CORE_OTHER;
> >  
> >  	if (src->st_shndx == SHN_UNDEF ||
> >  	    src->st_shndx >= info->hdr->e_shnum ||
> >  	    !src->st_name)
> > -		return SYM_IGNORED;
> > +		return lp_or_ignored;
> 
> [Severity: Low]
> Should symbol_classify() also exclude reserved ELF section indices
> (src->st_shndx >= SHN_LORESERVE), as elf_type() does?
> 
> elf_validity_cache_sechdrs() does not reject e_shnum >= SHN_LORESERVE.

I don't think this is an issue specific to symbol_classify().
e_shnum >= SHN_LORESERVE is invalid according to the ELF specification.

We could add a defensive check in elf_validity_cache_sechdrs().
We already rely on the validity of ELF metadata in many other
places, but I guess it wouldn't hurt? That would be a separate
patch, though.
