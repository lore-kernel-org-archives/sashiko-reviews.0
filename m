Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994933;
	b=sial+wHXJdt4cDQKxZG42t41BdUd86FOB1Ke898Ky8ZHG8GZ1utJLDVAbVPyLPSRrb2t
	 gKkIIILXMghJonkPFx8AZvRsgrGXwd4MZ8F05GuWrbv1weoXX813ox0jgzz4fGPY9IjTB
	 X99FpBgAcITXgcqUSdBA6J/3JNHEPpSvZzCconbrotloq1I9LaAd+bIpSEiNQoKfXNEaR
	 3MEREfOK4jiPthFxM6JidN6ev9HgEY4gAr1XkfTaFgzZYOmyghJcnOMQBHwsfjh9QuMVS
	 HB2aKoQl+OHnjlf9pZU9XAiBJNOurLzEBwmGVmKyGKJv7l6goCSnIrvgiNUlEDXTT/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tvae24mVs7+OG9qaLg5uAn/rygkPvyU1+hrlV6sip/Y=;
	b=GswCli0R5TTGeEesSGjOEkGua2G641iRWnv/zPm68cikiQuu7lTTz++lcYysOdW2u6dR
	 B2VGTFptOeP6pVorxone6ZOqO5RL0xyq+oUo3C27OEtx7glLcG9Hdu/5fRm0hkqgvG+hH
	 +yR4BMt24+WSOOHqAH9hyj3RZh5+2N8/QNpz+w8bm3bcbjekGRLK2vyas6gmZP6y1/Mb2
	 kFfGIcHod3u0UJZ9+jLwsZnd9n52IJkgTSWPXEvdap5leclLAvBR+EV67Gg6AlvwV4hdj
	 5cp+himAS//lFjFVaKotvRJiigrgssj+x5aYvx63YiGZQNYAzRUWRu496FulPNvP3Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=awkTY547;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3350E606A32F
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 13:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3350E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=awkTY547
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so554407e87.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 05:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796994930; x=1797599730; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tvae24mVs7+OG9qaLg5uAn/rygkPvyU1+hrlV6sip/Y=;
        b=awkTY547ZHbD4XBcxmV3wbsfo4qxVcAvIkEkLsawJVoB8E1VZTNLESGMP2Z7hCrxEv
         cqO/RYed4Gws2GuA/nKPeHgHknAhtnJsYJvAJLwgpXydKAq3SH/chZm/36muG4EeP3Vc
         bbtf6eRRD2UHd/7t0Jftbl31XgHn/YQcFfiny5yc0WX+sJxfrWwiH107vT71rj2KXMHu
         2MQWhApslmCi0sIh/QF+XgInccaqXcec/FSDlAEHamykzWzUIa0F4sDLsYtzqGD3Juw4
         cS+S5iFnLqTMzJTWGKXBadkobdAVRb1qpoFFrbjX0knBP3JNEQZNBUkPUq763FzwNA4f
         qXAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994930; x=1797599730;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tvae24mVs7+OG9qaLg5uAn/rygkPvyU1+hrlV6sip/Y=;
        b=0Rgbe43oNYXNHdfJRks39VkMWpKrMczYh2j+Z08Rn+sFbXV7Kio3+yiVndKqRfu8Fc
         DeCDJpp0f6CNpgRoQcxAzjmW4qehWTxiMVGPVoa35pOWpCW+Bw1fJ+buZM4v5nAZGYQM
         6JUMz2fxJGFHZz7FLCfyIYSdWQyQtSxmGXrM1loR+UX1UvNPLnRV12l8w0S+Rp3CytQO
         u0Y32h//x2ByR9H1sjhHZSVRVkQrWOlnLwaGS24+DiXdR6W9UE2K9vF1iPKOu4s0w60m
         rPeDS2sH+4odS2Lu0NWAa3/Gwbd+QL0L28tzgaTd1dqmqE3dyutwGGmbK9ByheZpBnzJ
         XoSg==
X-Gm-Message-State: AB4q+uHOpWeKanU0JxxzJigKNmHGUSUPs3NCfyw36kF5KC7nNckoX08p
	Wg3N4FUNkGxY5aCM1V0fKWHmWRpPDtfW2yk8bdAmvHE0fLelICmaL2CpsZL6T2jKa6cF45jsbK4
	SZex/xpQ=
X-Gm-Gg: AZFdTZcJBgSt8zVKTHeSaN6MoOcgcjkV0tpX47yRtdw6BBltBa4Ui51z9dZoEzA7nHH
	VGeAnbm/fQh6VOmXf50hBGRs6V0ZIhoJhyK64H/Ey+szQNC9isqRl4z+nZIlbVA/Q4l33Mo7rEt
	mSyYPe9d/zMVJf3LtyuRAYw64o8zi6+d9x6tyDXFFVN/A7WavUU8A31h3Mu1b3crynmgS5msy6n
	Ar0NRhCiwa8Mdu6cWt6JQrCAzfCRQTz7LaVPpdHu+WwSZ/MbYGmlbPP+adgLoq/UzuqiLhtgYce
	WZVmuOlnqQO91FV7DlrqaDO9T9N9X4rUgk87f3oDKkEbChMjPEa3IUpp1XBM4L32onEVlYJ+9NN
	WA2OPcDXBTGMfNjWv+XmOP2fWCfQmdpX+MmudsjS1WMK7HWw9obo6QEF4v4xLeUBd95Ylmuycbb
	FPy1IxWOIGVBtChOVxkkfAEUnRRnPgE7jDgbRGwWd88t8/CnJ1HdaX1aTtGNDEr360NDTQTMGW3
	U7cpXpvs6rCKooq6FBxFA//iLPjGaxRNeJnngdiF1ngi5LGHycKyNS1QEWrxjXLMdI1T0GfdDEj
	Ab5q4HuK9MUSJ1u3RES2i47k2mk4tnFuuBpc91vntvwZxEItCorbPv1cICM=
X-Received: by 2002:a05:6512:31c3:b0:5c3:a1b3:ccb with SMTP id 2adb3069b0e04-5c5055042demr689746e87.15.1796994930102;
        Fri, 11 Dec 2026 05:15:30 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b31361020asm3180051fa.9.2026.12.11.05.15.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:15:29 -0800 (PST)
Message-ID: <d7758815-f398-438b-a2df-9e7cdeb51b51@blackwall.org>
Date: Fri, 11 Dec 2026 15:15:28 +0200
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
Subject: Re: [PATCH bpf-next 07/15] net: support XDP multi links
Content-Language: en-US, bg
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-8-razor@blackwall.org>
 <sashiko-outbox-263470@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-263470@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 15:09, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: xdp_mprog_install() duplicates wrapper entries in XDP
>    BPF dispatcher
> - [Medium] net: xdp_mprog lifecycle runs multiple RCU waits and text
>    pokes under RTNL
> --
> 
> commit c59c5a8b8364348b07f56d44cb81c72df41578ef
> Author: Nikolay Aleksandrov <razor@blackwall.org>
> 
> net: support XDP multi links
> 
> This patch adds support for attaching multiple XDP programs to a device
> using BPF_XDP_INGRESS links.  Each device and mode runs the chain through
> a wrapper program installed via XDP_SETUP_PROG.
> 
>> diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
>> new file mode 100644
>> index 0000000000000..bc59e6045b0b3
>> --- /dev/null
>> +++ b/net/core/xdp_mprog.c
> 
> [ ... ]
> 
>> +static void xdp_mprog_publish(struct xdp_mprog *chain,
>> +			      const struct xdp_mprog_snapshot *next)
>> +{
>> +	const struct xdp_mprog_snapshot *old;
>> +
>> +	old = rcu_replace_pointer_rtnl(chain->active, next);
>> +	if (old != &xdp_mprog_empty)
>> +		synchronize_net();
>> +	bpf_prog_change_xdp(old->image, next->image);
>> +	if (old->image)
>> +		bpf_mprog_image_free(old->image);
>> +}
> 
> [Severity: Medium]
> Can xdp_mprog_publish() cause O(N) rtnl_lock() stalls and cross-CPU IPI
> storms during batch device unregistration?
> 
> Because rtnl_lock() is held, synchronize_net() escalates to
> synchronize_rcu_expedited(), and bpf_prog_change_xdp() then runs a
> static_call text poke plus a full synchronize_rcu() in
> bpf_dispatcher_update().
> 
> During batch teardown (unregister_netdevice_many_notify() ->
> dev_xdp_uninstall() -> xdp_mprog_destroy()), each device runs up to three
> synchronous RCU waits and two text pokes under rtnl_lock(), stalling
> networking control-plane operations linearly with device count.
> 
> Every attach, update, and detach also pays both waits under rtnl_lock().
> Because bpf_mprog_image_free() defers freeing via call_rcu(), could
> snapshot slot reuse use polled RCU grace periods instead of calling
> synchronize_net() unconditionally?
> 

Attach and detach wait about as often as tcx and a legacy XDP attach.
Teardown is heavier - a dev with a chain pays up to three grace
periods where a legacy program shared by many devices pays almost
none. Deduplicating the wrapper entry removes one of them and I'll
look at batching the rest in teardown.

>> +
>> +static int xdp_mprog_install(struct net_device *dev, enum bpf_xdp_mode mode,
>> +			     struct xdp_mprog *chain,
>> +			     const struct xdp_mprog_snapshot *next,
>> +			     struct netlink_ext_ack *extack)
>> +{
>> +	u32 flags = mode == XDP_MODE_SKB ? XDP_FLAGS_SKB_MODE :
>> +					   XDP_FLAGS_DRV_MODE;
>> +	int err;
>> +
>> +	chain->wrapper->aux->xdp_has_frags = mode == XDP_MODE_DRV &&
>> +					    next->progs[0]->aux->xdp_has_frags;
>> +	/* RX can enter the wrapper before XDP_SETUP_PROG returns */
>> +	rcu_assign_pointer(chain->active, next);
>> +	err = dev_xdp_install(dev, mode, dev_xdp_bpf_op(dev, mode), extack,
>> +			      flags, chain->wrapper);
>> +	if (err) {
>> +		xdp_mprog_publish(chain, &xdp_mprog_empty);
>> +		return err;
>> +	}
>> +	bpf_prog_change_xdp(NULL, next->image);
>> +	dev->xdp_state[mode].mprog = chain;
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Does xdp_mprog_install() waste global XDP dispatcher slots by registering
> duplicate xdp_mprog_run entries for every device?
> 
> xdp_mprog_alloc() creates a distinct struct bpf_prog wrapper per device
> and mode, all sharing wrapper->bpf_func = xdp_mprog_run.
> xdp_mprog_install() registers both chain->wrapper (via dev_xdp_install())
> and next->image in the 48-slot XDP dispatcher.
> 
> bpf_dispatcher_find_prog() deduplicates only by struct bpf_prog pointer,
> and arch_prepare_bpf_dispatcher() emits identical function pointers
> without deduplication, so N devices consume 2*N slots.
> 
> At 24 interfaces, BPF_DISPATCHER_MAX is exhausted, demoting subsequent
> multi-link images and newly attached legacy XDP programs host-wide to a
> dispatcher miss and indirect call on every packet, while inflating branch
> depth and I-cache footprint even below that limit.
> 

Right, the wrapper entries are identical. The dispatcher is a cache
so a miss costs an indirect call but stays correct. Deduplicating
entries by bpf_func so all chains share one wrapper entry is a small
change which I'll include in the next revision.


