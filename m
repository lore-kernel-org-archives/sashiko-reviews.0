Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121035;
	b=CoLGcdinbU+PWl9jDuB93uvPrf+oe5hS+PvrZbR3cP4vpOcLaH9hdISKG/LRmiaeUoig
	 FIHKNvJ8NyNMsNTL9Xd6KWRIvxGFW6i00qmJoDPYjKrIjidFzkd2lGfbN7s0Tau9fmJHC
	 ZiSYQlWCgTanpRAMVIGvaUJ0b03BxwdqL/LaNTzoIz1OO9+y5ydMKvseedbmSHRmShEdk
	 8AN7DB/p52dycy7aAs1QaSdL51yYQlSPc1OKvDovwrvge9O7nwexMFpDdu7Tx1k2J31+K
	 5aMy1+Ozi6VelGgZkI9fzNNtWOVGnn8YGgkGUD994+tK/LjCwjSs+7zopsCXvVEVj7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:From:In-Reply-To:References:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=1kp/zyBBwMwxKoUboxwFFVC4RHgPriD+sgJLsaZF6nM=;
	b=GjoT+f80AF/namwS+N96E4PGKe3t/mlgSHiFqUyn2MGSbdmfHmf/CV4Cd/enDzbjOAON
	 HAhA36Lpb9WYFfMPMcet95lFQXQPIe8ThobFq4R+2bqgQa3nwM8lfQEJUicULli/mMifP
	 HurGMADn8f9pOtBA72BK95jRm/jTd92XyaFyeRTRqB0srryhnmmlfTowbICZQEs/fu67W
	 ANpbWwHDTRQPajI3n1mobT9YfU6dQDmzn/XbVp3RiKmmX0VrEBkLo2t9nQCQS5dF1UGK6
	 y9zQDG8HfZNeNKBYNdDsuM14IIO0zH0dzXaWRz5GSxMYOeHSH3jiEwx3ukIo4ByXAhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmHAjaUo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20832606A325
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 00:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20832606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmHAjaUo
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b0d126f631so19057167b3.2
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 16:17:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797121034; cv=none;
        d=google.com; s=arc-20260327;
        b=OYmz0j9ELyYVL09pyLOOqpBr9ST4vpyJOx7fIxzF1lTm1JTWxuw3+QZLmN0gfUcW2F
         YA/HNpibP3ItX9T4VOhFSt7MzL+F3RbTx2VgIuzmkvHKEeB85V2mPEXIywoSTmoGX2xG
         I2mZpLPLuAtADPKPgm9cc+5OZ+rfDBBqvwszZBoS6NxA8USeYwwWwKDrDfCqj0+3GC2g
         TF7Coo01gzB9h2qi5npQAf4EQE4ONApVxV5+cZV7tVURN0U2XiW+ERNH9mzFCpDK3Gcj
         moFYHKQ2RANk58htyF3/kltirMD28pwBvjFCAvUNhOxwICVI5cVqpWzX5IprAA82fS4v
         Rc1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=1kp/zyBBwMwxKoUboxwFFVC4RHgPriD+sgJLsaZF6nM=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=Cyujy3ak5uOs056q6bmI+Zhf+4EPri/7tUh4I2SweVUoaIpb1ghTig0LHW/aqJoGAD
         jj2H2+QQc2Wb2PZs8+qwvCEIQkciIj49lgGnfH16ydzA11QJaoQ4UNiyppt9T1tTZVh7
         hvHt34O4sNVdZmKub0TN2jOpK3uMAI2BWA/5F7qgqIvr5ZnDGOXX8hA54E/uIQDjCZaM
         I5ZQMpaLd7+tzZG/9bzGKiLRBg5eH5/48uinSVkJ4ZN6yoeovvyXSow7GDYszY9rIHjS
         0dcfDBtw60c72Y3RT7GFwHbDWO4uWoYqm/obEmJomejRNMlBXLAJAGURMOOp4Uw0iPOO
         ZHoA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797121034; x=1797725834; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1kp/zyBBwMwxKoUboxwFFVC4RHgPriD+sgJLsaZF6nM=;
        b=ZmHAjaUoqWktS6s/iakRPOvvkahM1g5MUdow6bvgjOUVfmDzYQwXB4L5DTrBunUvhl
         FGYghn2eZ7XrC+3SYyhIhQ8y76Gxh7xFKBb4mChvqzM7Sit80oqfGAs16rqYd+BIwQ4g
         pFT+/ccNElDcUWBvlr7mMYX0j2Iq55AEXqB8as8vS1fQ/1CT4eQPnKn7DLskKftZV95L
         JxbqIz/kucast8M4tlrcNvp+fjMyQtCO2TdoIEY5tOwlWmavzyWYAU9+FjZ1TEtjIsHM
         d1bIHHMCJEaP2Qt7N8a58aE/U6tLw8fPn+X+jVo4EY3+Odh+5/0o9Qr4DumQX10H9pgv
         a0Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121034; x=1797725834;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1kp/zyBBwMwxKoUboxwFFVC4RHgPriD+sgJLsaZF6nM=;
        b=eB+AmXgw2j3QEcVn/mxtv3bHTIPyYc5yJn0otlpgKEcI4dSR5mqD8q5KfmPsTWk89G
         hQda7ToYDwgYaCL+GOyxCQmLOYhmXz5fDZqHk7M0HdSts1PAmNYFETPDy2x+FZGPOKBv
         s5jVB/cQPD5bVaxM69FM3dLEFeScPeJ7l88pSyt7ree46Yfo+yx4/R3NWpfI+IEPMVVw
         n5S6QVKHqubjTE3zvfffO8vUlg2PsbsO4Mc/ceYzP/aHbNSQUpUV3jooFd4A9NZGmkLZ
         VcxW6XkMOMz0lrb9CXJax5XhMts4NRqQU3tdqeWnjOpu1MqLxav5LacdZM1GTwg+0rMt
         E6Zw==
X-Gm-Message-State: AB4q+uEjHCWdHN0xeo1/VfJ/5dmMlP2D58VW117hEgmpDy/LBYfICSyi
	pXd8CE6clfLklfpwZEMnzOxNGoWGdediElZOvlfdEYP3xddWgtfNPaMdPE0i6e7BJTziN5MhYJK
	pbm0fKtN49Mv4yY5ly+1Kw3XcVPizs6zCTg==
X-Gm-Gg: AZFdTZfWTgYTWpGOF+QbtK8Pz7B76jQZ48mv1UVc/DRsnNZb8PeuRqXgREbO5JpFgSM
	us1DXSB8+7HM+ocy0IL4skJX/jUb8C/m80FJASvWxDu2toThD1CXCjumo23BSOW6ZW2ocHxXERp
	fPFGIqVMp65cu7Q/L813ubjpRRdQ0moEBqN8Hc9h0BuBVgOpZoaUfLZVW6CaRz/zgJV3RrqB5zw
	bo2j9aK88v526lUyBFtMscSC4nznpKKnnSAwth9q0p1e31XJXX3vdpVOVU8gRHgbQB7wGBl/8kB
	kqFF2FzaE8zTnIosMhKlbRpNaHjeQAw/LJNCieU64wvnRVJ+2yD/ZK0l8BWDqIyDbNLjeijz/Cq
	FbFO8ozY3cMnEmFLehglJsrqZr12lR/FWF/nRRoEkwS9Pme84LMa936VlFlsdKC8BcpKYJNs3wN
	3RKCFpzhjLtEvQ5eSZUTVWjWJ9CjigF2z+OageVrXKvzcE7R0CtSgKRByPBM292HhHO0lRdjaAx
	NhiBI5nydi115r6kPFyKa2i0hTV4H+pkpCpKDkH/g==
X-Received: by 2002:a05:690c:660a:b0:8b5:6873:52c2 with SMTP id
 00721157ae682-8b77719b607mr8074557b3.0.1797121034176; Sat, 12 Dec 2026
 16:17:14 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 16:17:12 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 19:16:27 -0500
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 12 Dec 2026 19:16:09 -0500
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-266085@kernel.org>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <20261211-mt7620-ethernet-rfc-20261208-v4-1-9c7c415f278f@gmail.com> <sashiko-outbox-266085@kernel.org>
Date: Sat, 12 Dec 2026 16:17:12 -0800
X-Gm-Features: Aa3M54o6kNcL8xNUdq3jqwNe70V2-HyXZY4LYgPrMZWSmfrW0t74jd5Ng8n_K6I
Message-ID: <CAKb52USXPWMAUmuCUtX9d9vF-42JHQeEB5mn=z_vNMb=t8eH+A@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 1/5] net: ethernet: mtk_eth_soc: honour
 the RX checksum feature flag
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Can disabling NETIF_F_RXCSUM now cause HW-LRO-coalesced TCP frames to be
> dropped when HW LRO flows are active?

I could confirm the feature mismatch in v4. The driver can keep LRO
enabled while clearing RXCSUM. The core dependency for GRO_HW does
not cover LRO.

In v5 I keep both features enabled while a rule is programmed. Without
rules, disabling RX checksumming also disables LRO. Insertion checks
the active LRO bit, and deletion still checks the capability.

I exercised the feature and rule callbacks in isolation. On MT7620A
the UDP socket received all valid test packets and none with a bad
checksum in either mode. In a separate diagnostic build, I sampled
eight descriptors with the L4-valid bit set per mode before GRO.
All eight frames had CHECKSUM_UNNECESSARY with RX checksumming on,
and none had it with RX checksumming off. This SoC has no HW LRO,
so I cannot confirm the TCP loss scenario on hardware.

Thanks,
Gleb
