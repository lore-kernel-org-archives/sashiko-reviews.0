Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587644;
	b=rnMdZXK8DOQSFezUZ7srzXJHpwMvS8TAp2p3cuBygpMgW2sCkRZYOn7J6DG2WVMOyyb9
	 uJc8y/T+YzSNi9aSB+kdQkSytl4n+Qb/tV2ro+HHkbj8nJy4vG6ZjPB+O5SKkzbDAfDIB
	 hXmA04793DNzkRsT8JVAd3rlOff4J0yYKIJuraodFF4OVvt5R7CwpzFbatmGesX3kQZ5x
	 4WFSZLNQ/QQQJ2Wo+ivWnpLhLv3mPRxF/EXyJAcPJbv5wZIck+t37rwzxfM5qD7HUjcAm
	 dKDK7lN4xCTHOiGm594mxBrSCIVX2/fdOVp/ZrV8CKW40ZZvvmTIoJr6FaCRpNnxU5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587644;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=EyC8QmQeHjfmP0UWjJN7L6QJU7C1gQW5OtEDDT9oMic=;
	b=zo/pIUJq7M9Zgt36gRRagHvT1/V1Ys2H3kmQl+uMbLUrZIjJvNdEMrYZk3i4A5M3AwB8
	 H8cQSXYlvnHoNlRM0c7A//+zVl8+ozROR3SkjLigvvg6ZgfiWsOnRVlX9Yee/q26S2Wgq
	 yzKCkYNyEAtyjfmGw/ZW6ECxjhs4qr7aehbXhFad30/AYiYBN+Gak8sadehfckyn9UiTM
	 9aIDPGs4D4uaADiAc6k3vAvf1fh1q4Tg/B1gr+3puaZuhPkfiXswiijpjnlg01Cluyn9o
	 3KAFzK37NUmROZBnrbMWC2NPtq28dT5VlUjSnNGfcZSvXqDePwV9m4sUCi08f+6JlWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BgVYWibW;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0AC3606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 09:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0AC3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BgVYWibW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797587642;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EyC8QmQeHjfmP0UWjJN7L6QJU7C1gQW5OtEDDT9oMic=;
	b=BgVYWibWPLi1tSgCrnQlx32fIltgqjGfLWRDtxe1GYcOvTxc3/3I+bO2A6MydY9EkqkVcY
	M35KGRVA//6/1FVPbd0tpAp9Z+7tuvkUJEpsjQfGxjvPQwqFT1/A9eyyTA4F1Vaa4fpAAC
	ZbOdDmdSK4v9tbTlapdYzPOg14Suklw=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-267-y0Nhl86dN4eMRbG7RKLodw-1; Fri, 18 Dec 2026 09:54:00 +0000
X-MC-Unique: y0Nhl86dN4eMRbG7RKLodw-1
X-Mimecast-MFC-AGG-ID: y0Nhl86dN4eMRbG7RKLodw_1797587639
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc1c59895aso14174085e9.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 01:54:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587639; x=1798192439;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EyC8QmQeHjfmP0UWjJN7L6QJU7C1gQW5OtEDDT9oMic=;
        b=yLuUs0EeTHeWq1DA6SiElQqXWVTPz6MOSy49LP7U9usrNW7KDEdo0RjhMee6nO75zd
         X0IFbNDUSbcHTsf93VnlF6faIvf5iwG8U7g4sgrZSS3/QmTUwv7ZcSddaR6Com6Uwwhv
         rMFzhEEd44WgwXQOkGiCivKdOSNDavH72PHkzZx1B90DTISnM7iXklrZPQXq10Wb1q0O
         2IFKnVg5YW4WafkZFSGvr1DqHMhavA56IQ9ACn22rPUa9fEwUNbuLlSFRUjqKqCwGTFG
         +aZc94Mk+oBTHSu65dTBR13CH4L5nWChbnw0pzjHeyPTMOUWtIamUmDZism8ubzAElI5
         okEQ==
X-Gm-Message-State: AB4q+uEVOpAif15atqvw/2zFIR3MRWl9kylNARwwoc0dQvIVvONedXgm
	oYctrLc5c7EVrw1xsIPOGkYx1ZHtLrtobJATm/T9M9s1mMGCmnUT1NOsRCallGac/xrhN2MniKt
	xCgjffzCtEuZfZ7WoDMPLikAc46BYdT5Z+81zTLI3ZsMx4TTDmRBVc03OQD+jjPCorRSZkc5Ipo
	dbieRG/WTSUSaRPSiv5LLyWyG4sXPDvGoWPgQx7OnZzu1/RF14tw==
X-Gm-Gg: AZFdTZf0QFOISHBlqq25DQYf2fMFCUXW5IbQYwdaPgFBvASyczEENqJ0LJ6EA+rsIWF
	EE/6dggn1PEGfQJzlKFFFKW4IhZzpGGBca4JFEVh624XhcTbz/sJ3P4XtaCEZaqZj5FOKzRsqYk
	DUNm6Dzn5w3/ef51VGL1lJ2H+trTMHTZdi/2tNI24MrbVyvEhXXlnsJbvBkWHli+TLT24lvZHXk
	ij7M7mouEw39nu61WgPhiDFGHgy9kcV2pHfLjMmG7AQanht1Ex6d7UpqrUOdWDTnScwZR7kzwxx
	74Zhh1sBGjWYnDF1mQE2k5amnxb0w6KMpWtExVyCFWsq4HZsfIsDvREma1l9szfVVAd0w49yKt4
	tKeyjIeLT+JF1cS26SfWoX92z+5+iaN7yxwBPSE2x+Xl8y5swTfw7Ae+zK57CNL/5XbFcMXWMXq
	dPMwktKeFoon+eMZm6Ag==
X-Received: by 2002:a05:600d:8408:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bda5f67b23mr19836195e9.28.1797587639099;
        Fri, 18 Dec 2026 01:53:59 -0800 (PST)
X-Received: by 2002:a05:600d:8408:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bda5f67b23mr19835975e9.28.1797587638721;
        Fri, 18 Dec 2026 01:53:58 -0800 (PST)
Received: from [192.168.0.101] (185-219-167-205-static.vivo.cz. [185.219.167.205])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd95e5dfbesm160534775e9.8.2026.12.18.01.53.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:53:58 -0800 (PST)
Message-ID: <90da8db0-2861-4314-89aa-7874df9a463d@redhat.com>
Date: Fri, 18 Dec 2026 10:53:57 +0100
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
Subject: Re: [PATCH bpf-next v3 1/3] bpf: Put unprivileged cBPF in separate
 packs for JIT-spraying mitigation
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <cover.1797585110.git.vmalik@redhat.com>
 <2b9f75664390005e32a36e5705f86801beaa8ebd.1797585110.git.vmalik@redhat.com>
 <sashiko-outbox-277185@kernel.org>
From: Viktor Malik <vmalik@redhat.com>
In-Reply-To: <sashiko-outbox-277185@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ms7CA_-ypf0YRQJESCrsJW5AJ6G3_LYvAmG48DnGZqM_1797587639
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 10:34, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] bpf: unpriv_cbpf pack segregation causes empty-pack thrashing
>   and IPI storms
> - [Low] bpf: bpf_prog_pack_alloc() refreshes unused dirty_map on
>   privileged packs
> --
> 
> commit aad2a27235c41c1e62e09a20e381cb593756b703
> Author: Viktor Malik <vmalik@redhat.com>
> 
> bpf: Put unprivileged cBPF in separate packs for JIT-spraying mitigation
> 
> This commit places unprivileged classic BPF programs into dedicated
> bpf_prog_pack instances when the JIT-spraying mitigation is armed, and
> restricts branch predictor flushes to unprivileged cBPF allocations.
> 
>> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
>> index dc000a6e137f3..2a35b34d0adcb 100644
>> --- a/kernel/bpf/core.c
>> +++ b/kernel/bpf/core.c
> 
> [ ... ]
> 
>> @@ -1353,6 +1357,8 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
>>  	}
>>  
>>  	list_for_each_entry(pack, &pack_list, list) {
>> +		if (pack->unpriv_cbpf != unpriv_cbpf)
>> +			continue;
>>  		pos = bitmap_find_next_zero_area(pack->bitmap, BPF_PROG_CHUNK_COUNT, 0, nbits, 0);
>>  		if (pos < BPF_PROG_CHUNK_COUNT)
>>  			goto found_free_area;
> 
> [Severity: Medium]
> Can isolating unprivileged cBPF into separate packs cause pack thrashing
> and IPI storms when no unprivileged cBPF program stays resident?
> 
> Before this patch, resident privileged BPF programs kept shared packs
> pinned in pack_list so short-lived unprivileged cBPF loads reused clean
> chunks.  With separate packs, bpf_prog_pack_free() immediately frees an
> unpriv_cbpf pack whenever its last program is released, since classic BPF
> skips RCU deferral in bpf_prog_free_deferred().
> 
> An unprivileged user can hit this in a loop with
> setsockopt(SO_ATTACH_REUSEPORT_CBPF) on a socket without SO_REUSEPORT,
> where sk_reuseport_attach_filter() JIT-allocates before failing and
> releasing the program.
> 
> Each cycle then allocates and frees a full BPF_PROG_PACK_SIZE execmem
> area with global TLB shootdowns and triggers a synchronous all-CPU IBPB
> IPI.
> 
> The later commit "bpf: Keep one cBPF pack allocated for systems with
> nohz_full CPUs" only pins a pack when nohz_full housekeeping is enabled,
> leaving default systems affected.  Keeping one unprivileged cBPF pack
> cached unconditionally would avoid this regression.

This is a good point. Originally, I limited the last commit to nohz_full
CPUs only not to introduce an unconditional 2MB memory overhead but it's
true that cBPF programs are typically short-lived and the unprivileged
cBPF pack may be freed often, introducing yet another IPI storm.

I'll merge patch #3 into patch #1 and will make it always keep one pack
for unprivileged cBPF programs allocated.

> 
>> @@ -1363,9 +1369,11 @@ void *bpf_prog_pack_alloc(u32 size, bpf_jit_fill_hole_t bpf_fill_ill_insns, bool
>>  		goto out;
>>  
>>  	pos = 0;
>> +	if (unpriv_cbpf)
>> +		pack->unpriv_cbpf = true;
>>  
>>  found_free_area:
>> -	if (need_clean) {
>> +	if (unpriv_cbpf) {
>>  		/*
>>  		 * The flush below covers all chunks that are free now. Chunks in
>>  		 * use stay dirty, the rest become clean.
> 
> [Severity: Low]
> Should the pack_list loop under found_free_area skip packs where
> !p->unpriv_cbpf?
> 
> pack->dirty_map is now only consulted for unpriv_cbpf packs, so calling
> bitmap_copy(p->dirty_map, p->bitmap, BPF_PROG_CHUNK_COUNT) on privileged
> packs copies unused bitmaps while holding the global pack_mutex.
> Similarly, bitmap_set(pack->dirty_map, pos, nbits) at found_clean_area
> only needs to run when unpriv_cbpf is true.

Good catch, we can now limit the bitmap_copy and bitmap_set operations
to the case when unpriv_cbpf is true. I'll update the patch in the next
version.

