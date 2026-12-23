Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044732;
	b=2wqw+g/skcSRNS3s6XUCLeE9QCjwo0RUjiTsX/qFG8KS3lWJ7HipEVxd5B0/UHhRUXkS
	 bVnghH91aE3g8FgtbThenkvaGSt+KuXH6t2VGd3rXMxklZbmDu4amstcDmC17EvBNSGvq
	 Gz2jWsg+a2JQyesOt8meRlb56yjQxMcsJXbfHT3aDqyX958kQcMw4svJBs0TiUeEcORka
	 ZOqPAfeaAOWGFs9pd82YB01xCbhlfs3L3kjULa9kPOgzJSw3n1YzO7CIZXqoxN9/A2SHu
	 E1oloGffAIjmVNGuBtdfoXa7UEctt61c8y5lbKvArJbpN75GF0q7e6OZJ8FCeRRvrog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044732;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=SFPmkF6jTcG8ijJrk0AWRz14F6hAhOhccav5+XUbJUM=;
	b=D3l87EQPYohrxYft4Q9+c2+UMBbEaLvro+bVi/bwz59FvVd3TbSqW42qkH39xMycIHW6
	 wqpDg/KS/fFQcglY9FDWsdPrufeDL1w5DXiRZ0JRNfX+pH05iOT9SnfJijkrrgXvto4Ap
	 GcuEdlnf7fhU6A+C7l+ARkGB2tq4omDzjhAYE7wJAchvABBx5EZ6s8W8f4uc4omZBnF8z
	 ryoyXkxZRLwivzbuxR1orv9XgGyuCVr1FwVPL3BzfHhbMhuyzwdcs4eTNfai76uBBcCI4
	 DXMxjnPSEmnq7hEg31U9eyFIuwGVut7fO7IyE8ydsISFsTwLinytjHHGG1N/Q+OOqiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYsfH0D1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3566D606A31A;
	Wed, 23 Dec 2026 16:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYsfH0D1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 648491F000D9;
	Wed, 23 Dec 2026 16:52:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044731;
	bh=SFPmkF6jTcG8ijJrk0AWRz14F6hAhOhccav5+XUbJUM=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=kYsfH0D1deF0kpJa/4i2Jxp6nPduW2jYNmLsci055FgDig9yuSaRiHYUY40ZalqXG
	 WK9rD+CwJTYjMS1Y/NSXyfxVYOHvWPWR8Tu45kzRuWUdYwwP1nThmGOycByjXhImf4
	 +Kj/qhIrtHEGwSPQSAv43hN2DBJq5aA1lxXJx8r3tLuDoAFZdd+nEPMZ4ZpzQrti1g
	 okHZ1ZX9YOTk16KKmjEtlTTQi7p2uFysVYJgDQyIkQgoHuC12cQDVoDDs+hUFrMx0k
	 Xgqj+LhWAo0CEsfXpZjgwmG0mdL9A+H5j10uHhtyO6HZnTjBqZnv1iUr+IgIP/tQJP
	 mphvNMl3yFr8w==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id AEF9F198003A;
	Wed, 23 Dec 2026 11:52:09 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Wed, 23 Dec 2026 11:52:09 -0500
X-ME-Sender: <xms:OPwra7RiJkAqVWMI5pB5B0NBfkq3zyLDSW3Sm7NY8nS1vhL9IFnqrA>
    <xme:OPwra3mShL5CUlinnwQkxS67iY6T51Ovh_wkj5cQDi1sqE6ef8jrMwT_okTWBIUax
    3K-NMWSaJqk_d8IYyr1Bsynwc0j93p1WCQFAtNRLNPpWq6q3tyNUFw>
X-ME-Proxy-Cause: dmFkZTFhvj0F5pDJR6dSfc8a/KSNr9Ksxr/M0+YBJoxo8jEGk1dhm3SgqYqyXejuYC+NT5
    FhyNeE7ie+iKJ1no4K7c9cdmWMw7WXJb5AF1PElsJ/Fr4ty7wy5cqwBBy17u/KyqZIlfVM
    CV17B+Vu8TSbz14e7LFItvDAAWmBq41HSwv4PaJgulRmsAAthL9AsJ+PESgD5xOGymNpa2
    Te0BwAmgvrfV+L22QCWPdZwFbJjOEAVoDh4TJ3UwfTkPBX0b2g1IqxeTKawoFluVBuujBo
    p9PBB0CzS3qQ20sEaiyoVSY2w6aDkXeR4PtnhZ4yfNrBC/57saf7hL16tPlQOnxtHzEMVi
    CAMtep9+ef3wV6bIx1crZePHCgbe9G3+rAKP2mdf0LXHApDU1KRB+wFeURdPtLQz9O+MYV
    Zl93XLkFxnvFG/CJJzepQngGa+96nazRFjNPxFSnrKHa8qJktN3RsN6S6jLxcouqlWuG1w
    A06UYGmTTFVP4vTtfuJYLCHTs1nxm/BhE+yvlTBXaLA3AlnE40WuY55kA6BgQ1fDAxjiZE
    WNRobqnRY01DQX+tlJhJyNOMzqJ1CT76IB5FDlSLUKnBKQwJ9WkM3i+zfbdavxWJ63zI9s
    jNpy5IbdBf85T57BUlL6ZlgIgDl+0I99GPCClWzDPu2g/T94kOgbh4QbdDug
X-ME-Proxy: <xmx:Ofwray57y_gRZwcQtLUfi74E5kh2uIlb4vIA91QnyZfVcPP7k3OxVw>
    <xmx:Ofwra3UUTYD8WjjkYxsILmZ9cV_vYsfqZnixhjQLuo970HfXLXQi5Q>
    <xmx:Ofwra0_n-bqE5JvMkrFYLHNDbxVw9YtLk-zFkV95_jfk8WNwwG3wuA>
    <xmx:OfwrazldOfzmxLu7vgTRY0UyfOsDz3t7_YdnV_s1c4A4JfA7uy4oXQ>
    <xmx:OfwrayV6zO_3EcF8r37LCXWfJUWJve1rjvuwCZ20nf5HE_7vutX0bqO7>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 8D9A22F8005D; Wed, 23 Dec 2026 11:52:08 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ArK5OMWCL6mN
Date: Wed, 23 Dec 2026 17:51:47 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Message-Id: <163b1cf6-f3b3-489c-bf70-b7f9f5fb5055@app.fastmail.com>
In-Reply-To: <sashiko-outbox-286267@kernel.org>
References: <20261223135223.2390-1-kaloz@kernel.org>
 <sashiko-outbox-286267@kernel.org>
Subject: Re: [PATCH] MIPS: Octeon: dts: Size the GPIO reg to cover GPIO_XBIT_CFG
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 23, 2026, at 15:01, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] MIPS: Octeon: dts: Fixes trailer cites GPIO driver instead of
>   DTS commit
> --
>
> commit 6e8720e1b15ab7ca99f3d1123a7582d12487212b
> Author: Imre Kaloz <kaloz@kernel.org>
>
>> MIPS: Octeon: dts: Size the GPIO reg to cover GPIO_XBIT_CFG
>>
>> The GPIO driver reaches GPIO_XBIT_CFGX for lines 16 and up, at offsets
>> 0x100 and above from the node base, past the 0x100-byte reg window.
>> Extend it to 0x140, which covers lines 16 to 23.
>>
>> Fixes: aca58a662067 ("gpio MIPS/OCTEON: Add a driver for OCTEON's on-chip GPIO pins.")
>> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
>
> [Severity: Low]
> Should the Fixes tag point to 736b1c9c957e ("MIPS: Octeon: Add device tree
> source files.") instead?
>
> Commit aca58a662067 ("gpio MIPS/OCTEON: Add a driver for OCTEON's on-chip
> GPIO pins.") only added the driver and already matched the hardware
> register layout.  The undersized 0x100-byte reg window in both Octeon
> devicetree files was introduced earlier:
>
>   Fixes: 736b1c9c957e ("MIPS: Octeon: Add device tree source files.")

The 0x100-byte window is already in the device trees added by 736b1c9c957e.
I tagged aca58a662067 because its driver is the first to access past the window
(the XBIT_CFG offset for lines 16 and up).

Thomas, if you prefer 736b1c9c957e, please swap the tag when applying, or
I can resend with that one.


Thanks,
Imre
