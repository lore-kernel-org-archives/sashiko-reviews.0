Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833243;
	b=waVHGKJyZCSWc1Hh63nptkJeOXVA9XXdXkmDud2dRc2AU5wAggyeyHODFDgbsmU3+J6P
	 6SzBTJh/MteljQgYetDbv1ptcJ1bWVV61qmlEOQcVzBObQxOIO4SVxowxBT0Rlz1ezOi6
	 HxdetxC7fw82brPqNPyIb2do0KhNLZ/16BF4eMSXWIvCAjyTWU2ZN/LWFCb6PNOuP2tZX
	 r9htc92iJCY530GX1tEctG+E/7lBKUold7TUXN94BIr1LucHNmmAdi9eIeazDk1A8Mjq7
	 26jIitr2kpy2axH0hjc1iGht9YHLPr+NgPKSrUkZyeuTdfnf6PI2dAp4naUmttF5RUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fdSJcf0hsFNF0yw9jcAtOCpA8yNGbzPlqDgiurC+k0c=;
	b=4Ujh3N1BO5E8SM59mXQagipqHqOTocBZQZZCpia50iFhuvlFZPDKmhhzKjYfrvXvrVTE
	 MHo9pOgdu6cyHx3hS1e6CVJz6bFgiAdz0uhnyaXQppkcC0848qBgOH2Yw9rhJ3ThVliAV
	 NMFgcaS7z6qhmmubAo70LcqUow/adcFfAl4C9+nXuMLnrE9QO84ykXIbktDny17g8uS0+
	 YDCqqbeOSUgSwpOQJJc3Ht9rAlO5YR5LB16w9vdfgJb4RcxSOHxfGWmtw6Ne/CIvip7nR
	 xTjSjLNGWitC8ti096LTSB2yDOP3vGEZIK+2rVaockpOvxnWmq8c3x3Sz5lvxoVgsuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDu5nFjJ;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A73606A31A
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 06:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDu5nFjJ
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-86520115f81so1712333a34.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 22:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833242; x=1798438042; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fdSJcf0hsFNF0yw9jcAtOCpA8yNGbzPlqDgiurC+k0c=;
        b=uDu5nFjJ9Y5qr9ORESuarih+gHt+eFFVeOwXvDgykN+mUr7Kt8JEVSzbT1o7lcShW4
         yRY4P1JsjriY/s6IKHV33kG4wskxNa6ato6lqAfytonWwj1kwfxgWfl00/8Lq8YFkFgI
         1UDMUl9aOVGb4OfWt535pUVIS04e+VY6t2O70ZYmYIGlvoifX7D0jGnaOTAwpkeBQ5+S
         7ElaEPg4V92s61EPmTC/4P4s4vd1D4nUEkVTluNnnOtXvZ4EXLFVDVz5VUHUJdHEyS9R
         Z8EK85TDwtM2xHjQOVA6xZeZ5O8VkBn5F7ZZxG9oNR+hrFG3llZi9lzx7m/7GuBkfsKG
         BiQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833242; x=1798438042;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fdSJcf0hsFNF0yw9jcAtOCpA8yNGbzPlqDgiurC+k0c=;
        b=jWeD8TYCjKEKSuHku0w0asFsrT7fU/jXpRGuycocWIa1w8gXKbWGgfu90+fD4Y+mNE
         U8ProJ1FKfjtCp+8H+RuHmQZjq8YcMnf6tbS0WfVmIZq1VF/B2LhO/IRBXHveHzuxh9B
         1wigYa4p+3KrZ3SM6FFZ+cyxZ0K1NNSPUpViboZmGx5OZ1izdd5ysnzBxMGIo3MLxPVH
         JTCbOTJCK5vLlm/9Zcpupj1+S7QeZM7Yp2FiUSoWivCYdu3X2/WCO0IQVV+T6pytTE7O
         5oBeFl5Gs90H8ze3i+yz6TgHKXwAgc+Z5to2Nj21I+a6CMHs7d6ZlxJMIqBsMi316U0A
         +/gg==
X-Gm-Message-State: AB4q+uGAC1K6hbiQ8k5TDnQmZSUstNNwP+lBoxdK2a03uO/BQZ4d26sW
	v0lBNnTgPkUOjiWjiBLtrvoPwlGdyFMsyF6UkeK1XYVLtbmDxPrVNI1dEUfMK2x82FI=
X-Gm-Gg: AZFdTZduZGQsCTNGubB+N6goX/t7iK63BEHqwIymhUNOuR1fFvGhoH4iEbO+gcbbfNq
	G3tiE7lxiPC5VdafyxydLe1uVitk+C625AOZivcCXJLWIqqdjGfr6t8bYoFaPcukT/8FSfL0J6A
	XzYUb1qa4nHYKFFer7/5HVf0R/s7WUktJWG6PdzXOvTm6QnkhPiXBv9QHVrE+uDAly0J7HNCR/3
	AmJUSLFn+MsyNpnuzXIWj5J6ExSy/liGZ7u6/Gp+c7cl7PzO0HaXOKWdYGAwtmD2CPN633hwGF7
	UXZWky7ufXl7wTpJ9iF038P862IAAHPkWyYhrQQzT7Yv5v+lETN9LcpVl9FjP/h1ZNMGZjWU/T9
	GtFgUBxVj8diuGdUEpW7zJr6XupBsiDh+JNS1pzkQ8kbGXx6HtMYax4Cg1P+mOVS5ERo1flPB+K
	C9ZGUk6jgBW6OHUSOvbhA27C/xwTcnK4v7IDeNJyajrAdNLT29Z63UnZysQriWqXQQ64a93Vf++
	UQLPwh35AmR70rYPWDkVUI2txISeSUiOH6AamnyUpZsdgf4Zh5PUE27ye4Ec9fYHqkaqhSGPd3J
	0/BNr2sxFZ2bPheu0arLzJGOz50+qD9aTmrlMb0pT+WSWRg27NXLRyYwzg==
X-Received: by 2002:a05:6820:c746:b0:71b:87e7:4f61 with SMTP id 006d021491bc7-72ec7f9d0f4mr3655639eaf.44.1797833242468;
        Sun, 20 Dec 2026 22:07:22 -0800 (PST)
Received: from [192.168.0.118] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm2301395eaf.8.2026.12.20.22.07.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:07:22 -0800 (PST)
Message-ID: <58dc189a-b26c-4963-b6e8-3870c093f5f4@gmail.com>
Date: Mon, 21 Dec 2026 00:07:20 -0600
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] PCI: Clear stale PME Status on AMD Phoenix Root Ports
 on resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261220-clear-root-pme-d3cold-v3-1-33c1e56f44af@gmail.com>
 <sashiko-outbox-280994@kernel.org>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <sashiko-outbox-280994@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

These are the trade-offs from the cover letter.

 > [Severity: Medium]
 > As reported by Priyank Rathod on v2 [1], does returning here on a 
non-port
 > Requester ID or breaking out after STALE_ROOT_PME_TRIES leave
 > PCI_EXP_RTSTA_PME stuck asserted?

Without this patch, a PME behind the stale one isn't serviced either, so 
this isn't a regression. In testing the promoted PME always had the 
port's Requester ID, and the retry limit was never hit. Handing other 
PMEs to the PME driver would need data->lock, i.e. a PME driver change.

 > [Severity: Medium]
 > Can clearing PCI_EXP_RTSTA_PME when the Requester ID matches the Root 
Port
 > silently drop wakeups from downstream conventional PCI devices?

00:01.1 only has a PCIe link to the GPU, so there are no conventional 
PCI devices directly below it, and the quirk only applies to [1022:14ed].

 > [Severity: Medium]
 > As reported by Priyank Rathod on v2 [1], can pcie_clear_root_pme_status()
 > here race with pcie_pme_work_fn() and wipe out a newly promoted 
downstream
 > PME?

This needs a real PME to arrive during the port's resume while a stale 
one is queued; at worst it's delayed until the device resends it.

Let me know if I'm wrong about any of this. Feels like I can't ever 
fully satisfy Sashiko ;D

Best Regards,
Ryan Brue
