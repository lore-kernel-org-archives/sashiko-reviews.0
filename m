Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711784;
	b=eBNyBIJ4vdf6UGueJ7/lRgmawADP31CIkV60WG8d5CrnofwmSzr2rmMvUmdWvKlP7vIt
	 VkYvz/KnIjH5HMvSKS6peSbkSnoQzdJx0vIaD18np7WjM5eB2dAxw5eJIDYQTZFgf1Es4
	 tVoYjl8f5AGsEr0FF06mQP4eVrVpRCyqe1p3m6DPjkqH2IWvIRAK1RK08cnyv2rsaYZNv
	 FooY7/VApWoB7ULitZ8+S++fRw9u7ml3eiiQvWBdsstpDZlN+CFZ4G6ovztoukJhz4vNO
	 WC3cm6NwR2Z/zYIAcF3LBEPFdjmEwEK4/aXB4EECJx65bRJJwB+u/Atiqt8DQwxQ1Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Kg3arq/5jc2KVIy4duD7UUr9+yApwbFwsjYhHa3VjjA=;
	b=3cnuJuyGSe/ktn0W7EjFpjsYOORdjaaKyUwtdTEhhct+f1HjpjELxR9pCmjiaVSwxNrm
	 YGrNCfW/LHaTW3FM81ccu13WUuahel4K2wYgXy9y+XzVLNqxUAX7zZeD+6mqrF1Ik5i9o
	 IjdJelgi/XImWCVu9yIidLz7ARv19ahX2rGgUTArty5WV4J9I4VxJ1Zn971hjTHCeXEWX
	 ZIXbdnas0iSIpbN8CAeTp9gzTAaNXk9vu8h5vdze4Hbf37DSDnrmcWu5LhSi6rgnynJnN
	 EhCq2pzwyTo5Oq0ZQfED91G7Y9SN0AhVBENq6dbNEo3va6j++JKauvzhI6GwGDKsn+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=io+JQ8Q2;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDE5606A332
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 20:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EDE5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=io+JQ8Q2
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c516a574bffso531666666b.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 12:23:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711782; x=1798316582; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kg3arq/5jc2KVIy4duD7UUr9+yApwbFwsjYhHa3VjjA=;
        b=io+JQ8Q29gOEn9NcLh8ppjjwPXox39MvN/lD8TtJlVWdRf2fxLl2BFySZxSBn2nSPE
         7oEj4bYDC85ceiohDU7Ujfd/0JPNOBoDhULele/rmPI2IUr32RYQlxypcNNvnANVrTnX
         kTxzxjF4ckEH8qlqch+wJx3+07kOySF1D65/fxaOXnxeMahS17rcAo/oyVzx2gPwudB2
         dsVBSq5orwSaCrABie/pacyf2zu/eBiox7KaN3yksCIEjdhOB5AoEMUBq3WzHphN9PLW
         yiEf5k9dRDjh92MUlcw6o2GhfYyNi0P83zr1Hn2fBieGJatJd0ObmK3s8iK00fgCwERq
         e7Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711782; x=1798316582;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kg3arq/5jc2KVIy4duD7UUr9+yApwbFwsjYhHa3VjjA=;
        b=p/Enyg6uMuR8oLSEGLqlTxPOerF4I7DJGLGCX5RDMWYpI5aL1SpPiZe/tCkKj0hP/8
         jyQDcIiNTT1JYQHmXZ4vLD7XjxIdbOUSjjYcBra8hX2TJgExuwTMcg9oDG/CmQ1sEVl9
         rmebDzl0CZRx/D0ONormu4o2LXVcPf1X0k4rILRyrX9S3prF2GxN1YExNkXXREvNuPsc
         Ox7n4N8jLTVoJxowEmzkt7WElMRn/kGD/zaDQGpMYd5ByD6I8CjktsPlMl6wlydBJl4F
         CUABf6fMKgxmxmWB0amXQdQVwpMgsY3aBdBzHTClFYRGeIsT9I2DozLjQzsjvW9BbRIt
         8+pQ==
X-Gm-Message-State: AB4q+uE+B0f3/f9/DvfsCmCsEgKs6DpXhqbOGHIKgXDT2jelU6z8/YBT
	gjtGKcGEfmFWWwY+LzugDC4OP9ix2dfZ8gSXB4XuMi9OxatlRIy4L/Y6J8hLtELicSUAyWkritX
	r253p5wxP
X-Gm-Gg: AZFdTZdwBA61Vt/mEMTYjGfov47PmRTOhjTwdJrOaxgEqlAlif5S4HoPc+7JxhgvUPD
	fndKu9wEp1n1jwDY0Ckv+kanacvihGu/ayfhCwMjlKoZoynkcJ2aHv6s/CNxgosNph7huCjrSl2
	U/5UfUForGjcg/weOKBPCxKfHP6h98umuo6k4rkVBq+hFgqb0AQx+oCqxSgGcB7x5qlDkiuWF9B
	29QPKQ1801P5EZybImKwAddLfuVHL/Qsp7Ra8HPMWsgrggW2plmvnHffJzJ9P2WqBj0dEMUGVhp
	WlPb2t8zeEOrNZVXR4dELk8nY8hQGSYtBAduQqCFx05dwkW3GwR7rqyTr1+61H0T3ToLOzOdepu
	t0cyc3OlURjSvXfsmQUf6Ge1h9EYJYaZ/0APDPT14tPcoZtGiomPGs+pBIu1PJZfk+RAwg/+jKM
	Vi9QDBxrXlyMTcRwFhW47IJFfIMUBeu8ji5EqrJDIQpe6bBADelXRIsqKGa5pIJMdXe5P8zwes3
	vB+Z9JM4m/8rQwIXus8PkWBGRRdzVBMVzlaBO5mdzZ2vN9SlODTfHuNKMADfrlDEb49W01xNcar
	X7uG6fWAOTujKINUzixD45CR9P0mXzXdJpAO4ZK614ZoC4NsqRUdxHZ3Ukg9CeOhuvfBEDmJXHs
	m19GxylXAjgjBpK9PiNsA1OQdMccCVxDQesySR9VMpKGr2bKzE/Lqr81gi95bJ49zXdffNApJVz
	q4Q8G6rrqJ9sY4+QQZkGcK3kTtBSNpsr2vWJzuhTeWczfRnN4kRokqzHcT8oGJOR+rSlkCYKTMj
	C248p+Ll+0GiULhLFozVNo1gyyTr/lq6Q4THRzUX5ByHl7C+Bjy+XGDr78FqzE7AMgmzDCHU4QS
	bBtjDB7kyh/E+4tbXO2ZNv2/odSBND5l8w==
X-Received: by 2002:a17:906:730e:b0:c56:cc8e:ea46 with SMTP id a640c23a62f3a-c599c20ddf0mr128756966b.1.1797711782526;
        Sat, 19 Dec 2026 12:23:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43ec17sm61144766b.2.2026.12.19.12.23.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:23:02 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org,
	linux-hyperv@vger.kernel.org
Subject: Re: [PATCH net v2 2/2] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Sat, 19 Dec 2026 21:23:03 +0100
Message-ID: <20261219202303.1688925-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-279621@kernel.org>
References: <20261218155018.993217-1-julius@bairaktaris.de> <20261218155018.993217-3-julius@bairaktaris.de> <sashiko-outbox-279621@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 19 Dec 2026 15:50:44 +0000, sashiko-bot@kernel.org wrote:
> - [Medium] hv_netvsc: one-channel fallback leaves rss_key zeroed for
>   later ethtool -L

Fixed in v3 by a new patch 2: every rndis_device starts with the key of
the device info it is made from, and the device info made at probe
carries netvsc_hash_key. ethtool -L combined 1 followed by combined N
reached the zero key without this series too.
https://lore.kernel.org/all/20261219201701.1672758-1-julius@bairaktaris.de/

> - [Medium] hv_netvsc: failed __netvsc_detach() in netvsc_subchan_setup()
>   wedges device

That is the state every netvsc_detach() caller (set_channels, change_mtu,
set_ringparam) leaves when __netvsc_detach() fails: TX disabled, XDP
removed, the old device kept. netvsc_subchan_setup() only logs the error
instead of returning it. ip link set down and up recovers the device,
since netvsc_open() enables TX again.

> - [Medium] hv_netvsc: early rndis_set_subchannel() errors race with
>   netvsc_sc_open()

On those returns a conforming host sends no sub channel offer: after a
send failure it never got the request, a status other than
NVSP_STAT_SUCCESS means it allocated none, and a grant above the request
is outside the protocol. netvsc_sc_open() does not run then.

> - [Medium] hv_netvsc: orphaned unopened subchannels break CPU offline
>   when none open

A sub channel whose vmbus_open() failed stays on the primary's sc_list,
and vmbus_channel_set_cpu() refuses to move a channel that is not open,
so hv_synic_cleanup() fails the offline. That is in the vmbus core since
3a7f7785eae7 ("drivers/hv: add CPU offlining support"), and a failed sub
channel is left in the same state without this series.

> - [Low] hv_netvsc: duplicate subchannel offer causes double
>   napi_disable() deadlock

vmbus_process_offer() accepts a second offer with a sub_channel_index
already on the sc_list, which only a misbehaving host sends. Without
this series netvsc_sc_open() already enables or disables NAPI k twice on
such an offer, since 9448ccd85336 ("net: hv_netvsc: fix loss of early
receive events from host during channel open."). The check belongs in
vmbus_process_offer(), which the series does not touch.

Julius
