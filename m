Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995945;
	b=pHGxG1YznUb1ONg2fWmvMLX/d950U2oVcgYuk+gmWqnKRhEMvM5aeHqXMoE4nT1N/MUb
	 vBlWfhtAM5OKhRxcca7EC+KZiUAJHmgpRLaoyGYoEFZd12N7MSXYJ3dLHeFYD5PpXnyJH
	 7DFEixGHF4SBpbXBHOu4dR4x82WbUy2H36+uaqKLVSQHn+z+eWP2Y7XJf/QJtusqnoirB
	 pQGRM+ft1P5iRIvYi1qC3N2g4HkwMotej9+HucvVLc1oUnNgUCQpzUVcwgMOzxZltBIqt
	 hmyaZ0jJ6oPoAAK/AJoAJqs0+pFQoniqSNiOOgjjKeEYAtLwtiAHQshwEMp5Tql2LAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RdU90Xbfr5vZGjiD3jQEH8F83VXS4I2aLgBZk4NLb+I=;
	b=L/qW96VEJHYuRz/PRQifH3tSO8eREQW4CnRF/kFZuSvSlwtMtBAPWUCy+Ay7M11RaRhq
	 3OEq9ENb26Ko1HszaKjIxREYnFUHGejqVFfl7QtKi7Qsof16eUOvjZyqsf3DspFRL9paI
	 PJuQfPURQ2cbSzV18TdildlE1cNFV6IUZruDpJOFZD+bgqsjUjpKxDj981rXXPHuJX6yE
	 5E62TKG3106URHlltcOzKJhGMwO+SUOHXN0QOEd38Y/EE6XKBoA0yLhZ0vL76ZHL5Cmdo
	 jhfWh+MwKBzhVOBjWfqazYTy1EhE6Id6Pj6JCfe0X0WxsqAlsfRhodoeIV7R/Z/LsUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Brk4X7Va;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AAEF606A684
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 13:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AAEF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Brk4X7Va
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso3560865e9.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 05:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796995943; x=1797600743; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RdU90Xbfr5vZGjiD3jQEH8F83VXS4I2aLgBZk4NLb+I=;
        b=Brk4X7VarYki/Hy52ZbohodHiy/wT4ioCtWtlKVx1PxA7niFZHYXhTxg8/iMr5R8fO
         qqvdSjnDeLmxP2On+6PSles2OlOLP/yF7b+JzK5ZKTy02/Cfpf4Yolff5Qm4LiRGhKns
         8WP18aTyqZ5w2AdBOX57kei8XtT/dKxJuwgElDZ8vm5ohUkkVbnLn5t2hzTzSXmoYeur
         m3cDQ0YqPlvXTImAokv1McNpk+gdIiS56zlrR7cs7WSCYyhjonMiCU1+iHyG7byc+Ggb
         EXPD/DgzJ5mijBOYCqeWvGpuV+7ibwieBPgeclBzrcuE5O5UoQdNn3B9cuuMeDGGtksQ
         pf2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995943; x=1797600743;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RdU90Xbfr5vZGjiD3jQEH8F83VXS4I2aLgBZk4NLb+I=;
        b=ME/5/TjVEiFYXx8t5uKjLufcpMVi4d/VKJa+z4A+r6vcYYpvO6UonzWYa014qQ8ztQ
         ewX9O/HfZgcKryssyKNj7gfPfqfg8jW+nGzIL+uTVYHDBLsb32WvoPPUbdkdBTM9p4PQ
         ywuQ6VJzhIreaE5+RKJAJ7R+5qp7xzQ9amAVQcodZFVt7KWWO4j3WkrRMAG10qf08tc8
         JG95L+YkLRddPAweHtWYdjmbJ/auEsvukjpH400gqKy8Jp5T9mP/Us73NRwFJnWW4BLu
         SmQJ6ppBCEfz82QNeWDtzXW8Bms/mnUoU1azoWus7UzIHASd50kMNtAZaZATTos5xdkd
         psvQ==
X-Gm-Message-State: APuU4Z9qrOUJaqJSbe/VP2vHuNZGxWSTqo7ZjKwEiqXVArVD10N2BZ1i
	JFOQlH08BqnGo3rROX44neZEBGb9Dx3+bm3fKZTE8jRw1OHosnuHym8FyNyqHrcnG0A9McD812r
	Rd0x9y1o=
X-Gm-Gg: AZFdTZf4Ps31W4erDU+BquPfd8CK0WQVGKYLLvm5E23MHo/TqkLBjs5vY//Hnx46wW1
	YdsHegSU+5FnMDM+UfyPllYE7I1k611r9kUrs5QDTxAwCgfhc26kDeMbTygHYJX7TL4WkskbO9V
	vCdm7YktsWwgHIAafofCyA/koVZOCwyCoNSmtU0UgPwkR0zISJ3C3BPUf21C6hKbRs+Qj5shQzU
	XVriLqTo6UI/dD72bKWTEMCHMUOUoeAv+bSugYuNnPbZTFv/SO0guZNQd7LEUIEgl9cYdMxfJNg
	+Xvhee/ZFA1eP/Ts8e5wH02y3jn3y6YdGBLlqA/1Ai5yFrS/N2cTHTyPeEL2zxRIEYX6Wfu1QJK
	cnhaRRJy/5vhdO0PFIsCs5NMJu7U6ncoMCZo9tWdGy2/UfCM6qha1oYRsZcMOmGfhtCVEuZNQgk
	hZqgBc3qdBx2ciZ7NUrCFftVh/Gu1XhIiBrAmwOag9G+fd0zt1H2x5WzYeqkRWfS/zsEGDcQiVc
	2k32HZvfBb+OCJ/fifeq6GS6uEEyhjLoANXAR0Bb7/eRHPd9s+CesJGS4G7B1YljXlSwFz1T2zr
	/rtHX9qXMe43Rf76arILSFGsZExubKQf8AIU0HGbFzpgM1sWu73NMUGNNNg=
X-Received: by 2002:a7b:c344:0:b0:4bc:1c8b:64b5 with SMTP id 5b1f17b1804b1-4bc2c04aa10mr27684885e9.3.1796995942766;
        Fri, 11 Dec 2026 05:32:22 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3ea11bea0sm2658986f8f.5.2026.12.11.05.32.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:32:21 -0800 (PST)
Message-ID: <66a51f63-f3e2-4adb-934e-97ea8a86f2ac@blackwall.org>
Date: Fri, 11 Dec 2026 15:32:19 +0200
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
Subject: Re: [PATCH bpf-next 08/15] net: run the legacy XDP program after
 multi links
Content-Language: en-US, bg
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-9-razor@blackwall.org>
 <sashiko-outbox-263486@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-263486@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 15:18, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] net: xdp_mprog_detach_link() retains wrapper when only legacy
>    XDP remains
> - [Medium] net: SKB xdp_mprog wrapper permanently drops xdp_has_frags on
>    legacy prog
> - [Low] bpf: non-standard multi-line comment style in
>    xdp_mprog_snapshot_build()
> --
> 
> commit 92743024c83e2941d1df63f4aceee1107a53cff8
> Author: Nikolay Aleksandrov <razor@blackwall.org>
> 
> net: run the legacy XDP program after multi links
> 
> This commit allows a legacy XDP program to coexist with XDP multi links
> in the same mode by running the legacy program at the tail of the multi
> chain snapshot and keeping the wrapper installed until both are removed.
> 
>> diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
>> index bc59e6045b0b3..b03f715746670 100644
>> --- a/net/core/xdp_mprog.c
>> +++ b/net/core/xdp_mprog.c
> 
> [ ... ]
> 
>> @@ -106,6 +109,13 @@ xdp_mprog_snapshot_build(struct xdp_mprog *chain, struct bpf_mprog_entry *entry)
>>   	next->count = 0;
>>   	bpf_mprog_foreach_prog(entry, fp, prog)
>>   		next->progs[next->count++] = prog;
>> +	if (legacy)
>> +		next->progs[next->count++] = legacy;
>> +	/* Preserve legacy verdicts, including an invalid return value that
>> +	 * happens to equal XDP_NEXT
>> +	 */
> 
> [Severity: Low]
> This isn't a bug, but BPF/XDP code uses the multi-line comment style with
> the opening /* on its own line rather than text on the same line.
> 

Both block comment styles are accepted since commit 82b8000c28b5
("net: drop special comment style"), this file follows the style
most of net/core uses.

> [ ... ]
> 
>> @@ -289,9 +304,10 @@ void xdp_mprog_detach_link(struct net_device *dev, struct bpf_xdp_link *link)
>>   					  &link->link, 0, 0, 0)))
>>   		return;
>>   
>> -	empty = !bpf_mprog_total(entry);
>> +	legacy = dev_xdp_prog(dev, mode);
>> +	empty = !bpf_mprog_total(entry) && !legacy;
>>   	if (!empty) {
>> -		next = xdp_mprog_snapshot_build(chain, entry);
>> +		next = xdp_mprog_snapshot_build(chain, entry, legacy);
>>   		xdp_mprog_publish(chain, next);
>>   	}
>>   	chain->entry = entry;
> 
> [Severity: Medium]
> Should xdp_mprog_detach_link() try to reinstall the legacy program directly
> into the driver when the last multi link detaches, rather than keeping
> chain->wrapper installed permanently?
> 
> After a transient multi link attaches and detaches alongside a legacy XDP
> program, every RX packet permanently pays a double BPF_DISPATCHER(xdp)
> dispatch, RCU dereference, and trampoline (or a retpoline indirect call
> plus two discarded sched_clock() calls when bpf_stats_enabled_key is on).
> 
> Because BPF_DISPATCHER(xdp) deduplicates by struct bpf_prog pointer across
> 48 global slots, each retained wrapper holds two slots (chain->wrapper and
> snapshot->image) even when devices share one legacy program, exhausting
> all slots across 24 devices with zero multi links left.
> 
> Eventual legacy teardown also incurs three synchronous RCU grace periods
> under rtnl_lock instead of one.  Trying to reinstall legacy via
> dev_xdp_install() and falling back to the 1-program snapshot only on
> driver error would avoid this regression.
> 

Right, the wrapper was kept so that releasing the last link cannot
fail. I'll reinstall the legacy program directly when the last link
goes and keep the wrapper only if the driver refuses it.

> [Severity: Medium]
> Can detaching the last XDP_MODE_SKB multi link leave a legacy
> xdp_has_frags program permanently without fragment support?
> 
> net/core/xdp_mprog.c:xdp_mprog_install() {
> 	...
> 	chain->wrapper->aux->xdp_has_frags = mode == XDP_MODE_DRV &&
> 					    next->progs[0]->aux->xdp_has_frags;
> 	...
> }
> 
> Once a multi link attaches in XDP_MODE_SKB alongside a legacy
> xdp_has_frags program, chain->wrapper is installed into dev->xdp_prog with
> xdp_has_frags cleared and stays there even after all multi links detach
> (despite generic_xdp_install() being infallible).
> 
> As a result, skb_cow_data_for_xdp() returns -EINVAL and
> netif_skb_check_for_xdp() permanently falls back from skb_pp_cow_data() to
> pskb_expand_head(..., GFP_ATOMIC) plus skb_linearize() on every nonlinear,
> cloned, or short-headroom SKB.
> 
> dev_xdp_sb_prog_count() also sees the wrapper and reports 1, causing
> ethnl_set_rings() to reject ETHTOOL_TCP_DATA_SPLIT_ENABLED even when no
> multi links remain attached.
> 

While multi links exist, generic chains see linear packets by design,
as documented. The lasting effect comes from the retained wrapper.
With the legacy program reinstalled on the last detach, it gets its
fragment support and the header data split check back.


