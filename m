Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414325;
	b=Iitu07kwPV183C7oXuiqZSkTxVEZaRCF1Bv49ybmLS4EZtnmfVcV9ayGQYDGbwj4kSMx
	 xDBbwAWnIkhu0e1rE9dZUDFWPKzjHw1UnU24Xdrx5qJyZ0X2s8xqg3NIyUCy0WvVnesmJ
	 +BUq1gMCMTjO4GiDnRR1DZNyR9lXiq/lOP5gOSQ2VUOEJ7ER5JTLIf6RDYm5Vw6HVomov
	 3GizTNtOTxmP/byeT8kyxvk3kGoz7crdI0HrmizQ13qqXA7dNZ+kz3jpoQC/sHqcP5xSg
	 yaji/PKq+LuONqLfbGpq+LEJulOqlPrkZ3GVXZeloJ52CgDAj7wpdli/NzwUx5s9+jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ru7wpn04Arf/TKNw9gpXPwBJh5DATcbWJ7WyRV/28VY=;
	b=VIKU+m9ias70rxwXe1ikckF10BryNHBz9/zYKSLKwttXIgChYnteHseUHig10FfCcPvy
	 8BuJiqFIDG7hU9t3hrHCrT8cb+IdZt3aq50YpOzuOvzBe8bGOx79YM1U/0Loez7aOXG87
	 WLayCNim9xDIRw0BF0wPkZrBSgoDbXuTaSw38czWhVlrPcac4re0jBfTZfH9ykhhibHkl
	 eY2XRisyYiuSiyaQxUqS93bnWV+zjJDgc0VOlZ1/kLyP/x0oU6jcVd4VE4Zu4lnLxYUJ8
	 9Wemzc55YWoVI13JE+Y7E2y1rTwA+6KpJNpmW5nFhZEVdy/OhzjJ3o9dwfIYS+5AxfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toyIzw+E;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA7B606A320
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 09:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA7B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toyIzw+E
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-49412eb1474so1041071f8f.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 01:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414323; x=1798019123; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ru7wpn04Arf/TKNw9gpXPwBJh5DATcbWJ7WyRV/28VY=;
        b=toyIzw+EgXIAgWFgnPeZObrGFFm5+7/ab+l+DGtDyvpAyzH5b528HMkVB6Xx1+sAEs
         XngOVS+hhnImRX+T916cpojUJe32Ja4mwuHk4SC6WQIXnWCQVx34GiLkpRx5ujyr0rc3
         NcY0jv42S2LUHJLZlxOCA37hrgP40u4/ESm1dK9S1k3/ooxaji6io8Tm9aTzRzFEYjY4
         Pt8ticFcTz2I+5FTp/IQFzaIhqH1ffF3/hH6BGisD0zccZ7q4vDvk8hTyPvla64wSi1J
         +utQMLZx3vuK2C4lWxGb+CqW881eGXzF0doGP2He6I0nbBV7rogZpIdBFG4AY9Jn4osz
         eJrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414323; x=1798019123;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ru7wpn04Arf/TKNw9gpXPwBJh5DATcbWJ7WyRV/28VY=;
        b=GsWv2CjRRcQkfJFPD44C3519wQIfCn/IMgNtzLrPtTuvmhHigYvJD1J6cjW5nfD0cd
         XVF7k8dgoyqNteA0JB9xIqUKYBlzcDCyTcInAf0ejbH8RsZhkW/tOqZRtgb5tfDbaDIB
         tdMfdlvxwFec+zIE32WdifRDjAHHtEzkDxos0oXowmUwoaXu51fJhi/g4doFgxPs1DCH
         4poFTizqUFQ8Q7YsrccgYeIMQEo1O4Wt/FNEPj8ZPyq279TJit2eP32siBlnocchuGbD
         7FXdWwCO+UCtk3RyKkWF/oN0KWOQ2UeP3BEX884WAEBinvAYLb/blzBF7z4vBbhTQRvt
         dZyQ==
X-Gm-Message-State: AB4q+uHH+c2CqvKmTOx15JDWyXU5O+kZpfqMu+SQeMMwZhUa49su4vUb
	egkdVkRhGORP5BfX3aLox5vqBBv4KPXvviY+YPpp4CZoDvInUVzoo4E1LiDA4r0l
X-Gm-Gg: AZFdTZevXxvQU5KkE8enB032m0J8iS36A+eD+vsaCdh3BhDn6JmeVuDJtjNR5bg4QO7
	1csb46rss2y9ZTgBIR/Hkz3FoeXds2nz/mb8SrBO2D/kJTon9RujT6YaD+RFTm+UFuMQVt377np
	KO9avNtBAFF+m0rjEbN6chJ40DvY1tn61osR93nXCp+C4QE6p1uq7Uyt2PynOBllKFvnRVSsB9y
	RPwknndDKjmssxs3HlH7QPk6PaNHnwntuABM8HkVZsIMiBQqAGO4YaVwdqBLUbcBMgToi8eL6xn
	YniY4Q36x+JNo1pZbNxg+J/R2gZ6BuU2RZbR/19/29B+aw3JTR2DfVuCZp6d52w+teQov2tBgBE
	hW982c+oNuoK/XGKQ5zJIk//UZufJJEVzWPWf0Bdl2gtk9viswVLNWKgDI401COV75AVBTxZQp6
	zbqO8bUhdeWxaTqYJSYAJPrDtpxh8e0vdJXgpDcEeDrui4oMFPMuVM4SUlgwLHd5vYeFeE0c2bD
	k31gp/7YnNeHrCCjYbIFZwbrMzX8+XAfsvAIIPgbgi3Nqhoh5FVx6U7bPkphPwUpM5fpz9fa58T
	ElKstzfAhnQGCAHJoeMInP8=
X-Received: by 2002:a05:6000:1a8b:b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4ea5c13c731mr3468323f8f.26.1797414322555;
        Wed, 16 Dec 2026 01:45:22 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm4329675f8f.9.2026.12.16.01.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:45:22 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 16 Dec 2026 10:45:20 +0100
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 2/6] bpf: Allow dereference of
 BTF_KIND_LOC_PARAM address
Message-ID: <ayJdsFJUGKa9An9A@krava>
References: <20261214213350.856157-1-jolsa@kernel.org>
 <20261214213350.856157-3-jolsa@kernel.org>
 <sashiko-outbox-269506@kernel.org>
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
In-Reply-To: <sashiko-outbox-269506@kernel.org>

On Mon, Dec 14, 2026 at 09:43:25PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] bpf: Fixes trailer cites 33c5a3278bdb instead of a3df11403e8c
> --
> 
> commit d070ab1cda43f5da86b9ec9724d843414b81ed67
> Author: Jiri Olsa <jolsa@kernel.org>
> 
> > bpf: Allow dereference of BTF_KIND_LOC_PARAM address
> >
> > The BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_CONST location describes
> > a parameter whose value is an address. Many inlined calls instead
> > take the value of a global or static variable, so the parameter
> > has to be read from the memory at the variable's address.
> >
> > Allow the BTF_LOC_PARAM_DEREF flag for the address location to
> > describe that, so pahole can emit such parameters instead of leaving
> > them without a location.
> >
> > As with the register dereference, the size is the size of the value
> > stored at the address, so it does not determine the number of value
> > words. The address is stored in one or two words regardless of size.
> >
> > The section name is allowed for the dereferenced address as well.
> >
> > The 7.4 kernel rejects the dereferenced address as invalid, so BTF
> > generated by newer pahole that emits it fails to load there. Allow it
> > in 7.4 as well, so it stays compatible with such BTF.
> >
> > Fixes: 33c5a3278bdb ("btf: Extend UAPI to support BTF location (inline site) info")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Alan Maguire <alan.maguire@oracle.com>
> > Signed-off-by: Jiri Olsa <jolsa@kernel.org>
> 
> [Severity: Low]
> Should the Fixes tag point to a3df11403e8c ("bpf: Verify BTF_KIND_LOC_PARAM
> vlen, flags") instead?
> 
> btf_loc_param_check_meta() in 33c5a3278bdb ("btf: Extend UAPI to support BTF
> location (inline site) info") did not validate p->flags.  The
> switch (p->flags) allowlist that rejects dereferenced address locations was
> introduced by a3df11403e8c ("bpf: Verify BTF_KIND_LOC_PARAM vlen, flags"):
> 
>   Fixes: a3df11403e8c ("bpf: Verify BTF_KIND_LOC_PARAM vlen, flags")

yes, it's better, will change

jirka
