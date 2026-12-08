Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765903;
	b=sbtxvHvaGz5KiMPMQB1/+bvqA4ffX0mSqJeXEAbvyts5jn7BLNPUO2KHD+0eMjeLG0xf
	 qqlEDFRPHRnU6j5H5rnQABKC1EAk+/L9+VZK4f2tljQn4AJ80KGe0QFaV2ycRl7U8sdwf
	 LjPorE44oK/xoSD/SMSGL+7skl//TmMqRHOdNKfm+IF1n2PCfWDG4IYCs5E1JoAQddtUQ
	 SXOZqMuuI50BCefxESxsZBxrHCtMQ5kL9ni8Krewyxx9RV54EXKAgooELVhJxi6q5ib3X
	 QoR7AzA6CWHDMXJUVe7i0q+fS9Kn3c5cfuZsElgER81o+vR7YoteaQ28tbpK0KqxBJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=dfPaVnf/yeQpJi850q3aXyx62lJCHaTpAEndshH1MMA=;
	b=NdQozfDoXC2OvLfTlm1x2e7m8pwyEnHmd0NM9QujUpmmA/QcSA02c9sle7zoS/F9BKAH
	 iY1U5QKNsHYS2iOJxgBaP+Uw10kLFg/bPq3XzdtRydjrhX23yOea+f6BwQF+iD1ogSd6y
	 VYH8zHow5S5ddIgbO9S8FN/CKHlLA2J+PZLpr/L1sB6ghKggiNaHDk7s/+CdJTaL6p1Fy
	 6oJjEqKgP+PrOhUKwAmDqupYsXWrY0ekNUJDm+oulCUt/cjmC46tN0ByLFnBH/KJKBys4
	 p7X/YBNISLkPwn/9Gl6WsHJ1JsfhYYatX0aQr8tNxGywGjowdfeioOHRpW0Dh9XszpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pB4skwvc;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A44860A2633
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 21:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A44860A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pB4skwvc
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b0d126f631so2974417b3.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 13:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765902; x=1797370702; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dfPaVnf/yeQpJi850q3aXyx62lJCHaTpAEndshH1MMA=;
        b=pB4skwvc50iguMj2Sry454XcHp50QMOCx+HXBpC2Jy8JETbGqHlROGkiatyWjsafii
         KwqKseEFYB6I1f+itjB74XgyRdJ+bIVj3VVqY7lTB1do+e1l1jlkvO1Oybbo3cmqaDOe
         JhgNYkVHYwyOv7it+Cs5ghTPljF89fmAcaleM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765902; x=1797370702;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dfPaVnf/yeQpJi850q3aXyx62lJCHaTpAEndshH1MMA=;
        b=2FM8a+a8aVbgJETw+fvrTAvAyoupK3eHEpSZ7PAtTQDvAI31TEB1iaQBgMn69NGhAA
         KmejHd9NoDFQ5K3WhgrpHggbYPqI+MCBjkQZnKTyeFt2oXO4ZcebYE8/lVNfcTcognu8
         EOBJXfaZAFrtyJgxDdhDzmnZcQKDTkDe/9tOp2Q2zBVqsuFXp/Pb+LujaqpKW9xHwgjw
         PUmIMdGnYwqFHqEj3gaDiCk/Fcu5APD2z/XOmr9dDWzDpPsgF/IuMKuSjme+hf+yglzb
         A3QezuXSBApXklMnJTew4qDIAP35nnS5I3FJLunJAhMsF1DGTxu9aXBQ/z76dwgjmdYo
         WN+w==
X-Gm-Message-State: AB4q+uFaqzD7a2gsuNM9l/ogwELtyiY/d+LHOJgb12SkVtWy2aUwMjjA
	bGnEVwqnBBAwaPr3EaikZfLQFzZPMLB4xKUR0PPEiSHLljcHzxqy3h4GLvv8SpO388I=
X-Gm-Gg: AZFdTZepykn+cPh9O6pMMVJgAhFOGz6W51OyBxUWdT0f9Do5YRpal8Ie+wg57qZbLxe
	qF9YZG+dftFRyrfbAFEuSaEbVXNx4EVrWvyR7arNQmsMnehf/Z82QAgNPgbbvTcs53rywipAuP0
	Wbo2yiPM24ZMQHAjQBaOgYvRkIopSy9G/S4c5G7aIYpSaT1Zw0/Juqtht1J/09AHCn07AblWB2J
	po38yQX+Iy+EYO7kOSj0w/ioABvRn5vpjvlfafn7Yn2dxBjn8YNMg3Iq0JL7UuNzAl7bKRyCe6c
	oLgqaiu6hGs+jeqjBS8iPmBUV2jXCa+MfnJ+kIPPX/ypDYHq8lf4sll43seyjkufFBbs1YKbVwa
	TBUei1qEy6LN9FFskSKrdE3HOsKY8qJO4kVZHQHrdYl1gMNpEEeHxuaTABf2dtX4MGOtytRGy4N
	g5RoPttDsuM/Ep+KB3thcDB1l5AcQH4trQM8pc+CDqVfdyYbWvxGIKkaiWKrFOWXXQ83xGnmkSW
	QF/AhgFcer5QHUeAWCoxFfMtRuUtD4A/Moi6AX2A9utrM2tViZepFDuI2CEP3IKt9IfPabhHG7E
	FMgTndAUPbTVwEC4EnH2ykVqVBjyqhfNFNlM9yzyvFsF638o7Wjde2YACqYVC6tA/mRdDaT4VWV
	YuIlzPIJSt8DhRvqdUTreYuIrZWXowGtytF8t3Zgf6ahKAQ+3GZSyYlz5m4cOFS0lpHsEuHdTte
	b+tSfXPzDp7P1AXWDGF9fULlXn8w1zhZOxT6opRndx3idirGEfyY3BAAzHVtH4yvC7nw0rzwRJL
	rEOMAvGO93VSe1VZls=
X-Received: by 2002:a05:690c:c6d3:b0:8b4:e97f:a939 with SMTP id 00721157ae682-8b735b461e0mr2382357b3.46.1796765901972;
        Tue, 08 Dec 2026 13:38:21 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736651246sm1594907b3.10.2026.12.08.13.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:21 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:19 -0500
From: Chris Down <chris@chrisdown.name>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: sashiko-reviews@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
Subject: Re: [PATCH v2 3/3] Documentation: kdump: Mention that the crashkernel
 offset must be aligned
In-Reply-To: <153ea0ef-b719-4f09-b657-82d26a15a208@infradead.org>
References: <cover.1796675686.git.chris@chrisdown.name>
 <8f39bcdbac601d37bc939d43e62cd03588c5b10b.1796675686.git.chris@chrisdown.name>
 <sashiko-outbox-255122@kernel.org>
 <153ea0ef-b719-4f09-b657-82d26a15a208@infradead.org>
Message-ID: <axh4y8BtLK-DuoXg@chrisdown.name>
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

Randy Dunlap writes:
>> Should "cromulent" be replaced with plain wording such as "if it is not
>> properly aligned"?  As informal slang, it may be unclear to readers of
>> kernel-parameters.txt, especially non-native English speakers.
>
>Yes.

Will do in v3, thanks.

Chris
