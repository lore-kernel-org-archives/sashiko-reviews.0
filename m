Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329685;
	b=Bd1B8GZ2Vb/pbL7KvDPtOvFkeeaWrq53mbAdL3PFzbTZjfEhkmCZ/CgQtHlsleElMf0S
	 0H7yoyRyy/NgaqB8aoYBLGwFz/cfPtmesZrL75EvI1OCdoC1IX9hjkcBGManzj0Lod8wR
	 GpTx36Yr+K9zd13wp58CU0AnjXRYzhgfYxgz+uJZCzQ9B4fVXSirNW+j4cVpaUfkl960j
	 f95IsRviK0z10W+XTdd2B63qb0iSV9EupNrjHxjlJiTBWGGlGypyVl3QXY7CIjX4rxstT
	 OSyNX08tGThrMG7b1dHuoyvc3/BPNLWRVTFVulogVIJDZklK4L8EvF/a2fCX7nQaasQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=5oa3sR5H8peUF8eGtWpEzMAQh1DRp5FOlruGWl63gaA=;
	b=zXSbRGn539HrABMfKa3H3mjiD4/udjHrqsB0sb5J3/2gkvnjmLwOnp3dsmGNvhFpUNUW
	 +Qpr+LyLajG9Dk7giPxr8nAAPtRA3XrOfHAg8fi7ZymDUP/hUSByAMPgp9wUoPRZM0/Tt
	 EgPsqCBtUF9F2057lOwWD3Vmw43MMi+AoqFaB3LjManq9Bsc3jbeAihFjXuGyFiWlbJHs
	 NB02GWSYXc4VTiQmCjr6nsIHQeeRTvLuE9bJAXgE1GDoN6fhqsX7SHhOrB/NsTNuz6Om9
	 geEjo9YrGOWaZYfuI44bxT+HzNzcnm6wVEE3U3Wlcu/xPxGrhiPHoHtK+Ls39evJcPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fS01gbze;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42BB4606A326
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 10:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42BB4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fS01gbze
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d543b6b6so4197867b3.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 02:14:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329684; cv=none;
        d=google.com; s=arc-20260327;
        b=P6bsCDOMgngMU2VPsLzrmT4LpfNhC6IXewh45hvhWk/899wnEvfLQi/CAAt4GR2Fz7
         rPEKySYtObzEYA+jFcrjTTTYYEKt0fg4KgVir1wFqFIxYT0lxiVEk9JJxirMiEnl86Px
         Wx/lxcdamN/vq//tuv7ZnpChGO7UgR4i9BhKjjfNqHZuljTvjr12IfPF4THq6P1+Nnu6
         +BuFLFQEZGJhm+RZ7u5sJFz+apdlfd4PKNuVFeTKaREyU2lGzhYXWe0lDpfPmhNqGaU/
         Kj74fm39QxYjUWtnS3uDMjbNXFWtJa1t0AjDS0ipEfRgjQ76gSaaztePSk5SGEth+Bk7
         EcEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=5oa3sR5H8peUF8eGtWpEzMAQh1DRp5FOlruGWl63gaA=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=TU6AqpkDFeDjq0dqLlfVs2ZAm8FQ20RjGjLgmdQS9VSk95os5fCFiUlQy7oMALNO37
         tGyINTCfCQ0zytQkM4mELyw1lYFmUzgwwD9l3w1xkYrhn2dOsruoQagqQ4Wskb+7uPEU
         8Qu8PuW/MeHZ8zw3f7EXuMaJhFCTN7ykMJk05iwlL/aKDel51eTWFv4DCl3Bt5qrqmqN
         pc4AuGldNMeAZ6JvLlbO9GsxVIdTasvuGF6DQ+gINfcN2mRDmVkZlEXe2I9t2c7S/0Wg
         SAW8TpnI8bfK4pSHMWlDX+sefKx5ZCJHoOjysgorNj1lPgRmuNrAOo2NHa/+1S7u29Jg
         kseA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329684; x=1797934484; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5oa3sR5H8peUF8eGtWpEzMAQh1DRp5FOlruGWl63gaA=;
        b=fS01gbzeWMW1YzsObHoUlHUH6fq3FxuknIjoc9S/04hEpbK60NrB7//bNUf5vHLJ1e
         xXkj0J1E91CbILXTKS1do4z/fq8NYXWJuL7/1zBaIwcucgETJqnD3r1HntYboU1sVR8Q
         efkC6af3l2HtSOGY2D1ttlHJGh4NDQy99wq9cjqd6Tc3IlwVWd0vpc4mFpZFEBAwIPgJ
         oRbctHb/hyuVQGqNyTht2WDXe0MRK+IO9h6U+ZOVGCyrVP0UdLUv6Fes943vcl8KRn6t
         usm3ckI8saxOk1K3khUum9O9dVgy3SKT7cTl10OXFitrb8aFA4UJnIvoQ1zLYR/KvKcc
         rPaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329684; x=1797934484;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5oa3sR5H8peUF8eGtWpEzMAQh1DRp5FOlruGWl63gaA=;
        b=kwIJZYeRhif3NK09haVsqY/hM8SoUV1SaRYUfwW4R7EgNxhgnTzWo2HvsukNtjtW0j
         /v07TU9070HtX7sMSATCQLTMcjD8fstlOlRfIJRHbNikbOeynNCPay67DPe3D0ck/dSp
         WKUn4gOU6j/OOnomWg2rfP3s1dmrsfmX9MdnxQIAPpTDs7g3TP8HfDS2Y/T3A0ceeuiK
         t4Ifp2pRWiFIj6UrFJ9bpwvuLC1Q+x2C7il9eo9sLofwl6CSvGlOWaAwn+p+WfmzacWA
         KWcyWmDCn/iFvPFPzFmw563An6IqhFRVdYeYyc0uYdruRC5KKWnItRaUxp5vr37NUTdr
         k94Q==
X-Gm-Message-State: AB4q+uHmXvZ9PpMpgc2kX/fVOgaM5fUO4OKsbIK3bq819hs4LiLudYYA
	iBuXXkFDdGJZSg/i19hxg4EOjO+PWUZgEWKI2e0LREMAFn5JH9BlqdD8bMK1+/d0r0qC1f1wHaZ
	XtWj4c6133zChcupqe9kxf4WAtHlRTc5FSXYS
X-Gm-Gg: AZFdTZc2/YtUeGWUAk0wFDU+dp0jLwdDzluvFmvVvqxSOi6qUE2r7AWze0oXASUvlsW
	OykQZMN0y3WSIDUxkMLFzTinDyOFlV7801+NQj++Fp4oCvbxDFfmrcmHwI6ju9H9Lku5kC7yRh0
	fj7K8ZGubCdUhGcGGsrW7p16JBaeqJGdChChnTwmS9LnJvv1n74gcy+OgyVm7skDKv89HwDFB/0
	hciCPuTikLBbGYvnCQPxX+UhzZneiGNGFSmXZn/K3qE7k4wqEOPD/eH5ivwa6KK23/A4q40mdJK
	bXi2KNVXJ+o+Jop4fjmeCcWSiMTpJAD2gHOavQndg7tAwE/9L/FfHob9YPiF6/JTyqlihkog/Mk
	AuKBrfUxqfgvvSMFc49hl3yhaZ2XrKCwikoI/skW4b4rrScUwlhFhnznaA9ic18f/c6qbYwZozp
	ID2r65BeofEZH/71T4r8HB8hYIevBH6PQmHe10MJ0gMC7IEw1cJtRh4BCBlkBvZsjUdwMsoDozn
	a3rwgMw4R+7oiQamyUgLaDa8Kj+a5QviP0gQ0IzYg==
X-Received: by 2002:a05:690c:6e85:b0:8b5:f36b:e10a with SMTP id
 00721157ae682-8b77767f617mr37886287b3.57.1797329684275; Tue, 15 Dec 2026
 02:14:44 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:43 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:16 -0800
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
 Tue, 15 Dec 2026 02:14:15 -0800
In-Reply-To: <sashiko-outbox-267508@kernel.org>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
 <20261213-mt7620-ethernet-rfc-20261208-v5-6-a301d5ab45d2@gmail.com> <sashiko-outbox-267508@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 15 Dec 2026 02:14:43 -0800
X-Gm-Features: Aa3M54rGZG_26_WqT_R_Ac2HrKDddDc-I0FSwptw3a7qOy_yYHk9H-uBY5ZTSMY
Message-ID: <CAKb52UR2uXUoSd4dKheQk+DANktZjDkBoCa4Mhn4SJsFho_HXg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 6/6] net: ethernet: mtk_eth_soc: report
 MT7620 CPU GDM1 statistics
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Should mt7620_get_base_stats() also populate rx/tx packets and bytes?

Thanks for catching the missing base statistics. I added the four
traffic counters using dev_get_tstats64(). A netlink client compared
them to RTM_GETLINK on a WE826-T2, including across a down/up cycle.
I did not run the full stats.py.

> Should checksum_errors be excluded from storage->rx_errors here?

I was wrong about the hardware passing bad packets to the stack
with the checker on. In v5 I traced the marked IPv4 UDP frames at
dev_sw_netstats_rx_add(). All twelve good frames reached that point,
and none of the six bad ones did. GDM1_RX_CERCNT rose by six.

In the updated code I kept the hardware errors in rx_errors, removed
rx-csum-bad and made RXCSUM control the GDM1 checker. With checking
on, three bad frames incremented rx_errors by three and none reached
AF_PACKET. With it off, all three reached AF_PACKET and UDP
InCsumErrors increased by three instead. In both runs the UDP socket
received six good packets and no bad ones.

Thanks,
Gleb
