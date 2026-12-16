Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424280;
	b=z8pQioDgGNqnrXs/IyQQ8u5bZ3iYW08WsV13sHvcCZr0rrU3ABUFlrBO7DHR45Vqto59
	 GJz+aQSnX0GvwDvNlM1ZjkUbG5l9tKMlYJdh088iacS64Vwx5AYufRq2KyfdGNw3emyXQ
	 +Hy/N7Pn5/pKU+p9EEHH0IveO5wzJ2FhSMrMQszmYmOygYU3aRMNJv37St/5g17IOgWMq
	 X02EewO6SLaYLvIEqRr/tUJkZIUlsQmu7LcvhEtvoDATRt1X+I5vocTEqgsgE1Y5ETQZ+
	 mtSjKEwtyxJYgHdlIJ6EME+6C+FE0FbYz6CeUF4JUMShRhtuL+nDDqrqo+GzE3vebow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HpOxRxCv+0e9RQ4ILmNREt3lv1xBmn+ZKxBlxcOGAmU=;
	b=bsoJOpZyqwv333gOqeNcpCxgCmIn4U/cjTaY+9HKJKPAwMIJY+2WgXyFwvgoaW8BW60z
	 CJN5/Daun1/AbvPjU5wjGVORs2vxSkU9NaL7UGWjaKuE1R2ZEE6cEsH5IyOpdoji9QpjP
	 1n5zbukmk2iJiqRVKVdrTNZ3nex4oNKfEjSp1zGWRUKvvOwoeb0dSGpubJbs0+te6QEsF
	 +gQc1LT5c/9/SNVBLWz0mMV6PclF6YX3UMNEYNaPtzsc8poVTs/tn9AgWuYXgM1XAtP87
	 DtQN4h1eqsIpfaKVDR/U/yYv7ehUDS4iHU56FuX2I4oy20gSKmyZabo9VcAR3x0XV2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NE3ir43s;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD143606A322
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 12:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD143606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NE3ir43s
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5588e01920so395806466b.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 04:31:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424278; x=1798029078; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HpOxRxCv+0e9RQ4ILmNREt3lv1xBmn+ZKxBlxcOGAmU=;
        b=NE3ir43svD41r3oeCY6MbjJGDQxBmAbgLh4Njcbk9Xrphv1Z3+ow2xsKtFQFvRcpxp
         dH4X5Hm1eMpGZa2R+Iw7JzSBleb6CTYCbR5DMaYNVkywlKXkQs7U2AY14orhA0OZXYA2
         4xfMZoIjspPxnmbvvVrRqlWAF3vPKwQZYDUVRfnKGBz1uQ10NC1r9iJvos7sXHlPmhk6
         +SO1VyWcm5nbxf5wmMTVlkPzEm4q6S8AQt2R7ou90CLpRrv+S/Yx8gDN47VyyIoIIQJz
         U0wcbMHI4upnms6b1/zYiJqy5+Ci8T7g8lF2ZSGfzIoWf2x32vlD1j9BiQBnTDo1tseH
         3q+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424278; x=1798029078;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HpOxRxCv+0e9RQ4ILmNREt3lv1xBmn+ZKxBlxcOGAmU=;
        b=QbJGtVoXWn6VTeloaVYW+SW0JPqjTkA+7Bfjdz2KBP9trEAPmEtG2kzgjHSqSW72fH
         CTRWQUSjhSqUCEu5g9/bFTMd0lVL66Uz6CsUXZE2cwnJ7sstyYNGYg5FTbhdWFuwUEWc
         /3jbl3B7CgHhR3qvve2ZGWlYL7JaSRXMVk3J584h+I5CwDp3xAxEjftEzOJ8oeiwVyDP
         ZNYfPW0uV2gyIFsL/LmqSAD5VjMmdRpsBBqJLYclE0ex8JSKsf5toraEf3B8SMXLID6u
         JmWduqRraoxwQR2T6F4h3wofh1gyS0vyVf4hAtopIPvNWVk4VSC+x3XbJq3TzYHuPS1+
         PP6w==
X-Gm-Message-State: AB4q+uHL7V1OVPJMnCiDR1hCo/9d/JSj/WfybuwZg0a5Xq8nwZIwvDwb
	k4v4yKkgIokixtOiArjVjy3M9kRq6TUDuOXQ7bkE7FAoV1IlTTKwxIEc2GftXq6i
X-Gm-Gg: AZFdTZebJLIYFNNypUFqQFjDUe6UbA+hdnMqRi9hBLpLVrnwS13xi0axDBdEQ1iASF9
	ftBN5vZbVJ8FGkR4D4zbnujs7swoO+4Nis12GVRmdtva3itOvAeoPYScrKwrq00pJtVTr5FRhnW
	pdawGqusQDTXVUwTM1OyM9YkZEDdTZMELg4OvssVOXNnUO8fAiLSkrPOIqPSp9Q5156N8K7PdJl
	wj4Y0qKarUatdIlF/RDgSaDAGsX+PMVxRJMV198RXcHiYDkIUt41N7cnUHuMoZoQSw61DoJFdSM
	nNlFTi7u3eayr4mZjSj9+8C2+u7XpAUOn8ZtYwbwon1GzvLXCHC3DzEBQNpoMzN2CVilzX2rkfL
	ym4g3c/Pa0v5xvKuNYNKHgdPswUOawzzkep7rWezq+3+ywF3e/WTd7oxTQzIRoiDuih3UcQkuPW
	Kie5joMDq9d3uISyt2t0YMslIqIowEwQUtu82tcBLrRxkBEsgh4ccmlVPJSKcv+2l5lKnLZIBWG
	EA6ajGnmMR2yVGh4u7+pnS/86IgDxlNizHmv4CkutnsVZSqyrxlpaifksBNItF7M2HtlxrAtvw0
	yy+svt3nyPof5+IiWzr5UPQ=
X-Received: by 2002:a17:907:774d:b0:c4c:9abd:7373 with SMTP id a640c23a62f3a-c567500bd0emr118601266b.33.1797424277703;
        Wed, 16 Dec 2026 04:31:17 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2722sm5127541f8f.50.2026.12.16.04.31.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:31:17 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 16 Dec 2026 13:31:15 +0100
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCHv2 bpf-next 4/6] bpftool: Show section of section-relative
 address location
Message-ID: <ayKEk-r44z_kXfcU@krava>
References: <20261216114153.1076562-1-jolsa@kernel.org>
 <20261216114153.1076562-5-jolsa@kernel.org>
 <sashiko-outbox-272930@kernel.org>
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
In-Reply-To: <sashiko-outbox-272930@kernel.org>

On Wed, Dec 16, 2026 at 11:48:44AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] bpftool: btf_loc_param_str() emits +- for negative signed
>   section addresses
> --
> 
> commit 6cf8496b941d6f603b4c1838c2f0d43a42ecb190
> Author: Jiri Olsa <jolsa@kernel.org>
> 
> bpftool: Show section of section-relative address location
> 
> This commit updates bpftool to include the ELF section name when
> formatting section-relative BTF_KIND_LOC_PARAM addresses.
> 
> > diff --git a/tools/bpf/bpftool/btf.c b/tools/bpf/bpftool/btf.c
> > index 71e8043c1ffc5..5104875831295 100644
> > --- a/tools/bpf/bpftool/btf.c
> > +++ b/tools/bpf/bpftool/btf.c
> 
> [ ... ]
> 
> > @@ -248,9 +253,11 @@ static void btf_loc_param_str(const struct btf_type *t, char *str, size_t sz)
> >  	if (num[0])
> >  		op = regs[0] ? (negative ? " - " : " + ") : negative ? "-" : "";
> >  
> > -	snprintf(str, sz, "%s%s%s%s%s%s",
> > +	snprintf(str, sz, "%s%s%s%s%s%s%s%s",
> >  		 p->flags & BTF_LOC_PARAM_DEREF ? "*(" : "",
> >  		 prefix,
> > +		 sec,
> > +		 sec[0] ? "+" : "",
> >  		 regs,
> >  		 op,
> >  		 num,
> 
> [Severity: Low]
> Can this emit "+-" when formatting a negative section-relative address?
> 
> btf_loc_param_check_meta() allows the flag combination
> BTF_LOC_PARAM_CONST | BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_SIGNED.  When
> such an entry has a section name and a negative value, op becomes "-"
> while sec[0] still appends "+", producing output like
> "address .data+-0x10" instead of "address .data-0x10".

can't happen, commented in previous version

jirka
