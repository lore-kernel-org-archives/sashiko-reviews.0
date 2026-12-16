Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414109;
	b=G5E2adidch3UKPA+biB/EcvnJDsiwNPwqkZL2xF2XLcK6wljDysnvmsn8Yg8aQWbuEY1
	 AoSLRyxo91n7bSZVFSbk5+5hbJxicTCSHUgFRNRKv/TPkRrpE/LdtXBMHVWeh3lFm9JYf
	 TZhRjPuqnvUuyfee5ongSrXGeJarjYW3CXtaOqg1z6vyiN0HaEXyBM8cY85UyWLDqIHUa
	 wcHlTAFXvjZ8JeiW6N/vK65duRxrmJNncrU0/g8JPfb/AgR4ZNaQcAlpdHbyCAWVZHyY1
	 A/pcxJChT5bxBauvPr1vPm5F+nNKQyyV/4Q0IQg2+Yi1YLbhvCdfu4CtZ9RSBH17Wxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=qTGZ0D0B90Y1Molfw0UtgfD+GhF9NaM30adcdOhHy/A=;
	b=1DS+e1OUdV5M2v5d1G2nbYW7WBsSLQxpcfqdWGDLVgsUZbuNfMadEwaY18ixm/qZyQ+x
	 o7UXX0VwDLM3WFSqMJamHjdNa/yrhR1kJFEng5IGj6NZWTwPEiMAIYNBqfPEo0WEnfm25
	 FQwzoyGe2K96hmbiv7sY/3FbyVWWMD2v4Unph/G0CeSqGyLcE+XSwqwTY2/UqukXD2J3w
	 K9uYRa984Ux32OogcvR5ViuqrySIYGdz5VF3dPb9c0ycoZEAEF1kstbkq4EGF9p8BOoni
	 eTt24aZPcePxOiBe9qT27qWHRQUpo3VRVuGEOJQYzZvBknUfd2a+0oq+k+p+9uXGJ4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OQqOmVJJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3177606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 09:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3177606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OQqOmVJJ
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f429e7f22eso34775ad.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 01:41:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414108; cv=none;
        d=google.com; s=arc-20260327;
        b=KuDw6aeUOz8ZxNC0UZEnn9Pno/MI11yDS1WTalf671JoaWRye7umsbQ6HYHlbgrKjq
         rCFikpxwajR8e4AQet2xMm1mw+wv9CiYW9b5EPWArUjx/AQmLjrGrINmHcmzP0hoy5kD
         Yjncf983wmFB1QwadzCePRBfwK1ZIdyNbMKY1OOc+caRaH9NOxYYXpV9qCIw0BBNJuXA
         anRBx2iajFdr3O2mNulBjWYNIOBvBvXmcOCqp4NqwDQhrkwPXo4GTnC/NfxzYuMoCS4l
         b5FLyM5469nrsYgVkbe7HP5Nvrkwp4zOl7LER9wrHSd24ZFI8XmzzD3xPDmrFPDax/Fn
         Dx/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qTGZ0D0B90Y1Molfw0UtgfD+GhF9NaM30adcdOhHy/A=;
        fh=Ut8PbJpHzCycCc6i/3l829KxmPIN5jzD4LJpTN5Thxk=;
        b=XoAsYRD3HQXvVc5u5FjmNXNWxiyhWtJZyaAHa9Wt6U/ExL3uApb8O+1BpNkP6nrcQC
         wBwVl1QZs6HGmXBLJGeE5RT5RbNl8w8kRJUBl6PzCnfdwJIfj77MRXyWaMeXkG7srR9u
         5zLA3TrCZZzg3E0o1mAbCQM/5nhwnf/UYORW5nJK8B6q9X7p3+r2HGckj7vGIy2sYxr2
         x16XfCP6L1zOxTD6dte9/HqMMQ9urBjezPpw2nULOfgyfHJq5rEeEvZCzSyJ2CqFDj2l
         WCF4Kv4M+rUvKguIun2JZFVnrJbQvfStqyOrTAHjA4ZFZ0oJD2DTRtzwCC93dtJ57mwV
         8+3w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414108; x=1798018908; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qTGZ0D0B90Y1Molfw0UtgfD+GhF9NaM30adcdOhHy/A=;
        b=OQqOmVJJ2TS/vWgx0hlCQnKrvv8szYjzUqZfHFAU6shtaeB7Fd4NB7wXrK/jouMieM
         cHcQXBmga43+vSSgTHUjzc9TbFYTuQ6HD4ugptrpAN3BNl/fdjPOVWJjthg+f+hLDRC5
         EhofN9clDXhX3O580j2xmRDV9oyelJ6x5gn7TCYvbaDPpugm5e7WPcAOEBkZg1WrUlgs
         +H3Z5EBhhM1KeRwDMmLRDRNJ8QRW9c+J89GvRe+MxWqttPcRNIjDtasLATo+bo26+KzJ
         nY5CNp1zkoaYfHXaBkwRQIQbwbcQBGwZ6VXCDhpB5fKIl2nE/qmPuCFYFMwGnKpffKLu
         BQ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414108; x=1798018908;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qTGZ0D0B90Y1Molfw0UtgfD+GhF9NaM30adcdOhHy/A=;
        b=WpZXeHRidpOFcyPTDLhFM+IldX2iww1sp/UE/k5fVJgRzdRqJRpIfqUSpcmAnGXQsV
         VRnBxzbPdPTRHQ+pdvp9x1ZSdUVTjoxoSNDgHybMxEJL0IGr1ZA5r40EQQAW//RenYF5
         Om0HFRE+lw9W6l1Ydl2MQh8IjGxOw2Gelmj5jhrWtWCkuPbjfOXXREvlJ4w5QKJ2vo8S
         gFNoJu1n9c0DEGdDhFkKbhYukIEAiqKRFF2fzPk1x8Xr5a44hxk7qrUr0uMbt+1FlJze
         Z/YUbfzITwhenzJ9NKvRMh/BBgqMytKD46h0dsjPysaPDN7IkVL0+q903aq9JWAtpRsr
         NbZw==
X-Gm-Message-State: AB4q+uEBYlR8sP59JJ5SCBoup1TmV4DFvlBBhtbBmNep0hQJx5IaxLlm
	eGhOYnIKqw4Iv9cIBXW8Nny95yWGItN7UHqeUy2NUil34K+xWMU01Wdh/ctYn0QXJ7r6F0O0f0N
	+IaC3cfWCHifGSHHlDzonyj2wjGA/qB0OqaHkirDhqECu8EVgSImN6lRiDBEzXQ==
X-Gm-Gg: AZFdTZeqUK9K3nCl6wIu0PTeHogS2TTZ4DwcydIJ5+C8zwO5nenJ93xUNpaQYC6+Bsq
	h/3vPntQEfd6mXcwsh/+4N8/yYC6Hlr6s3doMQDZ0qY5QfAtAxapi7aQ8TBTHYlevXrbpji/cwl
	Z08dOcZySwkSPo1XQX9DyzV3L8pjrAzjO6R3lBkBJJTvsUAaIAdxJ6tlJmADOBUAWzIOdwWom6o
	nuvP+CSG7Ng73NJLtuUecBoGxCxf24KiNuXSp/GmUlbilUJayEHVBcrg2oAojjGCfzd9NfYEVmP
	gFWkmHqS4a0fpnnc+X/WQ+xUvCSvIKERNpTJwawF0Tue7ZctwQKuFRfuCZqMVvyGcNwXiBOVpdf
	eeWRNks9EVdhJG4pGokrld7x+OKL4VKIqkf0KluWx9WFwXiIugMZPpGHe0X6a0fPlRxSih/hbGa
	piuKkjESkNm9Ldo/l3vw==
X-Received: by 2002:a17:903:26c3:b0:2f1:b898:8833 with SMTP id
 d9443c01a7336-2f5207c6995mr2408895ad.35.1797414107810; Wed, 16 Dec 2026
 01:41:47 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-9-stani@google.com>
 <sashiko-outbox-221486@kernel.org>
In-Reply-To: <sashiko-outbox-221486@kernel.org>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:41:36 -0500
X-Gm-Features: Aa3M54oAsE8yl8hdZQkt-B8vSGV6ntFOz8AHBt7G-3R1rJgkbPO51xG-NVZrrJU
Message-ID: <CAMGmCKer+0Gw5FWDp4EnhkEN9M-vqGQeE3shx2txcmx1imF8nQ@mail.gmail.com>
Subject: Re: [PATCH iwl-next 08/15] idpf: psp: add support for psp rx key allocation
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Nov 18, 2026 at 4:29 PM UTC, sashiko-bot@kernel.org wrote:
> Can idpf_psp_rx_spi_alloc() race with a hard reset and trigger a
> use-after-free or NULL pointer dereference on the default mailbox queues?

No: the PSP core only calls the PSP device ops while the PSP device is
registered, and on a hard reset the patch that registers the device
(part 2, not posted yet) unregisters it before idpf_vc_core_deinit() and
idpf_deinit_dflt_mbx() tear down the mailbox. psp_dev_unregister() takes
psd->lock, which the core holds while it calls an op, so it waits for an
op in progress, and no op is called after it. That ordering is also why
the ops don't check idpf_is_psp_ena(): the device is only registered
once PSP was negotiated, and is unregistered before the next
negotiation. v2 will document this in idpf_psp_unregister().

> This isn't a bug, but vports are freed and reallocated via
> idpf_vport_alloc() during a hard reset rather than a soft reset

Right, the comment will be fixed in v2.

> This problem wasn't introduced by this patch, but does idpf_vport_alloc()
> leak vport->tx_tstamp_caps [1] if RSS initialization fails before
> adapter->vports[idx] is assigned?

That one is independent of this series, I'll look at it separately.

Stan
