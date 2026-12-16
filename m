Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414231;
	b=fYqxXYVFbY5n62ynnyUD9c30+LeBRhE7Dqgr2UFeFbOaPaiMndwcLnE47FYX9SlWpI1c
	 uDz0pLZ+U8B715i5kTwF//FJuy3qxK8G7jUbQE7Hxe+fkekM1d58h14bS4MvymH3cn8qX
	 YgRiR2krqfeW+Q36AaPorQ0lJCLNWSQfLqVM2xzTT5MLsZhJ4lwN7opqI152znCURzahY
	 4EIYVSlv4SJZOrou6HxUliGhLWMacpPUxOEtNX3pk0bICWoo6RUrE2Zg+0ceXPSE1ejgq
	 fVmR1Eb6AfTFn3g1QJ61xKjfYENU4HTA2X0RUA6AZ0cggoqpetXnB+qem97bMy2nyzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=UXjxZHSazFlWe+yCmWCU9E+aOg3w++tWS/WHOP5yw8c=;
	b=Llv/XsMDW1XzRt8ss5wjFwG/iXD4ZrLOhl8UOSRGh5I54ZaVGFDxwkxKiuSeyp/FgGPv
	 /KXckJJJEiLY7fYArm0BVBqfiuWtAp+J3jBv6lFGSDLPtoMTjLaNOxyaUxwjks5q/Ivrc
	 uz5w53ajXhKy86RZgFcuhbxe9yawJllHhg3PYnmOAKANvUtAhqZ4L0j1JBOI+MdGjmOBf
	 pOuGqKN4ViQ2HZVgLDu6xIJ5fzS+S3HAokbPvBIm8dtFDxV0OTsgGXgmA//ra0fYkhxkk
	 ZrqjUrz2qvA7YhlxwkFDvIpRkqFzetQzl8ke+wBarAEvBskWZBn47krSefqwBbBWJSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J9WGIg97;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA53606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 09:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J9WGIg97
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so47285ad.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 01:43:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414230; cv=none;
        d=google.com; s=arc-20260327;
        b=URcKreUl7x8yE+5oVyH8Zst7Q64S0uJ3mAoa3eKXKTt1OnwM0wS+nuIi9CEFF0hBOC
         CqebGk7jM6CxSah4oLnrmLaYGbUD387WXTLe6zvET9f1tZ/CoEUDHOEAvLsCVCaqbs/G
         UnJmFb/kfRbYA4uk/liCd20sNqriOiWz/gouT2otsAMrmz6W6dQHaXBTEeNEm3LBYrGn
         a4VzaTGpCsragcQJe7GtGELkjEZJ+krFGnXCkK6fU8s+kgEHsWw0PB8/WlFScpOPOSaq
         plUEEVu1Ow/XBvf+TsYkmHE0J/lqnUl8NI2HjgUdD5ZB4VeHa4DBBGqkVDcvSMttLU9I
         S3Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UXjxZHSazFlWe+yCmWCU9E+aOg3w++tWS/WHOP5yw8c=;
        fh=Ut8PbJpHzCycCc6i/3l829KxmPIN5jzD4LJpTN5Thxk=;
        b=MMyLNUVVWRyrUsFmEqKx08Od4sJ9foa95XVqL+WIu5c4/T3O/Ho+KazOSz5lo3M52o
         TxquyWZ5c/UI4sTrgjBLWbsoh+xOjKya1wmSlPQiSsRQsSrExVc5bd0RdyP7Vd5sbnlC
         W0zOcoaeo4+l0J2v6urVqiVLfY4djAf84cvom+jQJRkQiTbV3frC79rHW+fuZvmCeLw0
         8lHr/OcOWT0SLd82BohSRJoNlAcS6ACeW+ZRsqMVsorvvK/Laa/gB5Uf4J7uudq2OHsh
         GAAvAMJ9Q1MEn4koPCPWtv/R7g/jk/JmH0mW4j0UI3x07VUf1qSJljKbH1m16yO1DERw
         wCmw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414230; x=1798019030; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UXjxZHSazFlWe+yCmWCU9E+aOg3w++tWS/WHOP5yw8c=;
        b=J9WGIg97fNeDdnOYHj85BVEZog7V4bFUtD8BxYt1Vei3T+g21o1mosGCA5IshQHC9W
         MwZ2QJiGRl4/e/zvvJi3VY79KmPHhHMlmBY/Xf32joR61o4ez2G99d0EAQXNevfjckLK
         jCRVzNyLoxWsfiaPew+FiDgr2ERmF7/IlEHi53227GnuqESlg44jLsHexbgkRWeEu+y+
         UmCwHKkZPEuVh9aVtErFzqM2cIyXemF8b39ge6U5LNEEs4wecVxnawrAGfMm06M3VkBX
         xtC8TSIQdQ/XbRBqdtj2danvfZVMIp2lYJkCV8sSs4jxV09jEoqqCtkKKnX6daRqPNrc
         NhOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414230; x=1798019030;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UXjxZHSazFlWe+yCmWCU9E+aOg3w++tWS/WHOP5yw8c=;
        b=aoqA6AoS5dy2D5kztAn8eI5UNu+ACZ/GgMJ+A9H+C2/QC8xhHO40PSdWhOr9ttTp6s
         pgKZW/JM0E4ChZkKkVfN/yVkx1KToNsrvrLxXxEIkFDxTljFvo5iHbAF64rq3Ze6BT5n
         C/hkdGJdJ7diRdwEgICSyVMYMJqEzkf3Ya0AHPuwoCIT1SrW9wWomjPKbtTOBrh06ixT
         u0eV9J12Lfq4qrA3d99Hsrz1EonVDmPXcJsVYWsENwEAfHAhYpND9qPsBrfmVRfxFRIk
         kh24uchQxN2NCNqKt4jIGinbhIrRKQr7Y1PCkj6Bno46rEPTkDnq7Y7lbQM7uSUAcmeL
         gExQ==
X-Gm-Message-State: AB4q+uFgCMXv1wxWkwIasVWgHGv+YiNz6aneqD839K1YW17+deSLCwEN
	6g3q8/PZ1/9Szjh1fdrtZAuj9+01pj/yodoHQsna7OHaHA7X3RXmp0aviHJRW+c4B6Fcy3JSI4i
	k85uJBxl/rjKJzrsePeKbHw7eZ9eCsa4sMk9afx5ZBaxcVcGUImvMsg8Il4fY/g==
X-Gm-Gg: AZFdTZcRZ1KkBh7bBAqKZA9DyWVdfNSpDjmfG374sGTWysCebeS2/Pu6yiKWFGWiCTH
	ei+BvOjggnLFt7ROrc08rzDKjNiX8OoSuJRb1tpHr9XGJSCQxFy+Crvg8Hk4AI0YNygZEAUUhBp
	QRfcDdJ4ogQLYWGOXkfLL5Wsox7DNDtae0EPahanCKGP1qHPB+vdiEqKONi/dFpcMxDC8C/OIQl
	1oI/NGmp2oKsKDm5j+QXb5uMrMPUTOBCecyI0vwFzvN/3GnRE3CyiqdWgh9JDHcZNKnsro5YWsN
	T2etBEyMBzftBo9AkpCoWOxklQ2apAFZ7q5vZ6ddXwEpqkTWjK7eG8MQaroNosMNz+Pj6d7tSQC
	6XMsWlOHKt7Nw3WZwRc8+EzkQx6C2I032Wk+1ACq6GQ8W1resb+9vrBrfgZF21K0vc8ZpXMIDIY
	I2tz5FC0PX/jl+nxZ8FA==
X-Received: by 2002:a17:902:dad1:b0:2dd:8958:f8d5 with SMTP id
 d9443c01a7336-2f51ec7cbe1mr2577545ad.6.1797414229385; Wed, 16 Dec 2026
 01:43:49 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-13-stani@google.com>
 <sashiko-outbox-221490@kernel.org>
In-Reply-To: <sashiko-outbox-221490@kernel.org>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:43:38 -0500
X-Gm-Features: Aa3M54qmROjOItY9_kmWMVWhEKQxRKzeG5xJA-7bnn7Ce8ppGZBde63nYvsrASU
Message-ID: <CAMGmCKcf9ns5PuCSrO+5fycuojRzK=DPmuo55ks_tScN9SBKoA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 12/15] idpf: psp: add support for psp tx key deletion
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Nov 18, 2026 at 4:29 PM UTC, sashiko-bot@kernel.org wrote:
> Can idpf_psp_recv_late_reply() read adapter->psp.keys_lost before
> idpf_send_delete_psp_keys() adds the timed-out request's keys to it?

Yes, thanks. The SA indexes deleted by such a reply were also never
given back to the SADB accounting, until the next core init. In v2, the
SA indexes a late deletion reply reports deleted are moved from
keys_lost to keys_removed at once, up to the ones counted as lost, and
the rest is held back while a deletion request is in flight: it is
counted once the request timed out, after its SA indexes were counted
as lost, and discarded if the request got its own reply. All of it is
done under del_lock, which also serializes it with the reset of the
counters on core init.

Stan
