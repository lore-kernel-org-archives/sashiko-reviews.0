Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.195.37.255
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993066;
	b=hIBAhyjGHbMGY+2clbG8nJRW3mhyvEvd1JAHVan/zsZ35G8CdRH7r1Pqp6xa3/RJhLKq
	 /Gd+pxOrZcFt+CMAGjmNw6L1itGwdiKCM9kCLqJ5jHznxgxCwI99tzcrGNL8DxAQffa6r
	 XYkz7bQAzxdQE7XlbyAd3Q3kuZ/H1NdgnhasJq+YzA6Z3mTAiDTO4FTPcmTOylCctl44I
	 M1Z2q2u9KX6Lh/R8qD1y4v/XhiYh4m86FrXR1m9/ibYedN+cuLmM3rVVbiWGQSgSRSg66
	 H3Y7KB0xrrqXTKrAd4d5+i+/Mw4eLMMLrMnusaRL6/JPlL1z39j7GvH659MwvzR9GLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993066;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=b/fpB9PtmTG7hwt8xCzDGFW3nzxUVhQmPL2aaS5Ul3U=;
	b=DNp2VA/bNmBibt12PmhHmPOsk1NZruqgw+XEivx/u29Qo4u2/IkXROn8Wp/hT2z+wBuC
	 aSFbjo9yY48+2JfIcNV4ZR7WuSYWIDPWI/zzyZE/09DGcmc0v8FB6mw8re9tjSbMnNNm1
	 ktUAV6ZxbvZPnYMFtfYD8YB9PW2J4Wgo+4upEz5eeuzUyk2VOuzE2icvh2+KMhg4vhsux
	 +EB+LHiphdJClv9o3gsmDwPA45n06nnQNN9gzCo5L7/3FinSnDRI99V9Vzi8ZpZz3aZsq
	 55i89/8pq9m4ulBjw8ujxSsJoB60YjjqfHcjS7+AU6Cur0lNyBnm3bHsaB3GV89gu+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dreschner.net;
	spf=pass smtp.mailfrom=dreschner.net;
	dkim=pass header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=czeyhAUM;
	arc=none smtp.remote-ip=159.195.37.255
Received: from server-g12.dreschner.net (server-g12.dreschner.net [159.195.37.255])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE9B3606A68F
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 02:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE9B3606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dreschner.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dreschner.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=czeyhAUM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dreschner.net;
	s=202602; t=1797993058;
	bh=OHaJfeIA0SwQGXASx8pzKpfel8TNDaVK1SVlnLEIq+k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=czeyhAUMKNp20YZuekVnwBU/WswXrv0xeOsYdg+rl7u2y12CGobK0gpmgdLGBqfVe
	 wkZ5OIm+MjDWeuXCmyv+9nbPY0WYol6xAF5xrzxzjTcLfu8iy9OMK7ugaFxYSRyuUL
	 zvFUxdxooaAWTFaXC4LDlCk4kGGWf3xSd6o6skmNQNVgQUq8zC70P3bDUOYYtjZIhW
	 JjObxNyPjW4rGqalubu4jKYDKMdDNdrOHPPW1BISPzU8ZeFVTekdqP99NZxL76tVSM
	 s85s8eaF2/BNcum74FwplTsjc+qOUV+GEJBOJEVC3Wmx81KSB3rQWC5We5nMVvXrgV
	 +ZHruVa6K5lfeCCs7BMVOGsHPvFAgfYgA9iOc7BqHPObqlLA5vaA7tK1j0LV9Fn9sD
	 j0W0+/WINMp7NqCbk+BrFCoFqJU4UxoVd+R+wLJw4z8vpJ19FZ7ufc1GIYfY6oXUoD
	 Q7RvuwizXMh9Q4kv8DCkcPSFQxzy1BsigEZ6U50D2lDxGksuDYBf5YpvrZXAi5Aen4
	 O4O4iQzANymV4486fCLlP07rJkLxKYIn8xX3N0a7IhkZFPLrWZc+I6wNFoCorEhJDZ
	 nYOz0WcDgzJhKnHW1NBtAc5ExXajRyaCXNLY4Ekiy3qqVwYCfz3sHEVOi78FJ3Pnzz
	 M7PuE1apuqrQ9vAojaRYLTb8=
Received: from [192.168.100.143] (p5dc2d0f4.dip0.t-ipconnect.de [93.194.208.244])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by server-g12.dreschner.net (Postfix) with ESMTPSA id EAFD95F7F2;
	Wed, 23 Dec 2026 03:30:57 +0100 (CET)
Message-ID: <206703ca-ee81-46ac-af2a-dc835a6803ae@dreschner.net>
Date: Wed, 23 Dec 2026 03:30:51 +0100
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
Subject: Re: [RFC PATCH] ata: libata-scsi: avoid stalls when switching between
 PMP links
To: Damien Le Moal <dlemoal@kernel.org>,
 David Dreschner <kernel-2026@dreschner.net>, sashiko-reviews@lists.linux.dev
Cc: linux-ide@vger.kernel.org, cassel@kernel.org
References: <20261220124831.736359-1-kernel-2026@dreschner.net>
 <sashiko-outbox-280362@kernel.org>
 <ce0eb0ef-4c80-4f91-9228-93b90a1483d4@dreschner.net>
 <4b78591b-4e3f-4333-945c-3d6d8846ec46@kernel.org>
Content-Language: de-DE, en-US
From: David Dreschner <david@dreschner.net>
In-Reply-To: <4b78591b-4e3f-4333-945c-3d6d8846ec46@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

There are two reasons:

1. If ->queuecommand() returns SCSI_MLQUEUE_HOST_BUSY, scsi_queue_rq()
    does not add the device to the starved list. So it has to wait for
    the blk-mq retry.

2. If I add it there, host_blocked stops scsi_starved_list_run(). It is
    set again when the port is idle, but reserved for the waiting device
    (ap->excl_link), and the other device sends a command.

With both fixed, the starved list does its job. For 2, I let
scsi_starved_list_run() ignore host_blocked if no command is active.

4 KiB random reads per second on my two SSDs together, and the longest
read at QD8:

                original    only 1     1 + 2     my v2
    QD1            14482     14763     14835     14823
    QD8            18537      1182     32752     41798
    QD32           20414      2599     38329     42043
    longest      40.2 ms   32.1 ms    1.9 ms   16.2 ms

v2 is faster because it switches between the SSDs less often. The
drawback from my last mail is the same with v2 and 1 + 2.

I would prefer 1 + 2: it is slower than v2, but still much faster than
the original at QD8 and QD32, and its longest read is the shortest.
Should I send it as an RFC to linux-scsi? It affects all drivers that
refuse commands in ->queuecommand(), and I can only test libata.

I ran the test on my server. Claude Code (claude-opus-5-6) did the
analysis, wrote the test and drafted this mail.

David

On 12/23/26 00:49, Damien Le Moal wrote:
> On 12/21/26 02:25, David Dreschner wrote:
>> Thanks. I have a v2 for these points and will send it once I know
>> whether the approach is OK.
>>
>> 1. Race with the removal of a device: right. It takes a removal through
>>      the SCSI layer (echo 1 > /sys/block/sdX/device/delete), because on
>>      hot unplug libata clears dev->sdev first. v2 holds a q_usage_counter
>>      reference while it runs the queue. With an artificially widened race
>>      window, KASAN reported a use-after-free with v1 and nothing with v2.
>>
>> 2. Wake-ups during EH: useless, but harmless, because
>>      scsi_restart_operations() runs all queues afterwards. v2 skips them.
>>
>> 3. Too many wake-ups: if a link has reserved the port (ap->excl_link),
>>      v2 wakes only that link. In a VM, v1 and v2 are equally fast with two
>>      and three devices.
>>
>> While testing v2, I found a drawback of both versions that I had not
>> mentioned. A device with one small command at a time now gets one turn
>> per batch of the other device. Before, it could send many commands while
>> the other device waited for its retry. In a VM with a simulated port
>> multiplier, with 4 KiB reads (QD1) on one device and 256 KiB writes
>> (QD16) on the other:
>>
>>                           before       v2
>>     reads per second        1889       83
>>     longest read           52 ms    21 ms
>>     writes              142 MB/s 294 MB/s
>>
>> On my SSDs, with big reads on the other device, the small reads are then
>> about as slow as if both went to the same SSD: medians of 72 and 66 per
>> second on two SSDs, 67 and 64 on one (1 MiB reads, QD4).
>>
>> Damien, Niklas: is that acceptable? And is it OK to run the queues from
>> libata, or would you prefer a helper in the SCSI layer?
> 
> Calling the block layer directly from libata is not great, to say the least.
> Given that the scsi layer tightly manages the queue reruns, that could also
> cause troubles. So I am not too warm to this.
> 
> But more importantly, something is off here: scsi_end_request() calls
> scsi_run_queue_async() which calls either the requeue work if the host
> starved_list is not empty or blk_mq_run_hw_queues() otherwise.
> 
> So if the host starved list is not empty, the queues for all devices with
> deferred commands should be restarted when a command complete on one of the
> devices. That is: scsi_requeue_run_queue() -> scsi_run_queue() ->
> scsi_starved_list_run() should run the queues for all devices that had starved
> commands on the starved list.
> 
> That is clearly not happening, or happening too slowly? I think we need to dig
> into this as that should be the appropriate way to do what your patch is
> attempting. Since you have a working setup, could you try to figure out why the
> starved list is not doing its job?
> 

