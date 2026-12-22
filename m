Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972520;
	b=ZXAuxg4HqBoSTZ2Mp+dEFm/9P3ro1uACvMHjttvY0AxIrEyNz3gJ5s9K8keJrcVrCzXi
	 6YjwKh0p+tKF70JCPUG1ls4HMXMCK9Fyz/0l63s3HM/5QSqCg6GvRnN8RO5OPo/Sagx4Y
	 qFSx4agMCSLmtDb7lUU+qXxPQmc4TGyX7zm0opa16kpmXB+0DGNCFH33OWHFN1K4H7CXW
	 Nh3/cP1SWGS0ujyfGwDvaRc/TrWX2sWBcA4BsbI094tOoIkyaLqT6Kw6lKyPO9ySVebsy
	 wHHsnq3DgmvPL7PiOszH/DChcjSNk4urO27BautxarY1PV+CwIbw8aFPtb0w4l3nnPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=BDmSoRuhoJ61wtf9/0z70R2J3wEY4KO/NEQ5nt+9ong=;
	b=cFGAeKGrO3q9QmrEKQV0oLoOyGi/FjnFn/gqc48bU46dIeVH/fCLD9JTxfAdEjN1GLZF
	 JXLp/tb2aCh0eToB7b7yZXyTRJB802j1f1SRrJBhIX6gtkW70TV2WNRV7Ts9kEfZDWn2x
	 MhJ4sg1ufV/IUTzzBMbYwaY0UXZqlDX2zSbBbq/P/CKOEluC90h3sQ51aviIOC6dlBMhB
	 TFolLTtB0A0YUHqFDM1Fy+XShdqWRKaqPPHi0rIpNRL5XBSAQX1T5mW3JOMNQL9mOarqI
	 k3IMBNQfzUwu3MTikhAdNh4l6KqlOKzD0iyXg3AhlBuYWHVMO3plAnb8yG4DDbgMzmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TrRgFIvN;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E113606A338
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 20:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E113606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TrRgFIvN
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso942662f8f.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 12:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797972519; x=1798577319; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BDmSoRuhoJ61wtf9/0z70R2J3wEY4KO/NEQ5nt+9ong=;
        b=TrRgFIvNWYUw3V4yrEexewWkxNJmeRfFqj+9ccAXsfFF1CvX+utHOhmLStNb0CHNtN
         phDU47QFXxSlHXS/ZNrvL4amOmYgz0PaHJlpdvFiZOKtOCocfo3Hn5wUrMZfX/I9Kg6r
         1ivct4bBENjiuJ/a2mY17Ex94nk7KFi+VmE5bwzgqcLxRpWdl8YDYk5ZoKUKFRDV3wxB
         w+r8WX+L74ZrwmeUHtjSaJo9InGz0NlqFcQyByMPYGwO9U4TP7mMqAIoOSj0PC0LUW6S
         S9UYSYnwJyYXpX4OgpIorLZuFUK65o/j7KJ8pm+PwtWduAiapbxiai5V+fIjOShA94I8
         WHNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972519; x=1798577319;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDmSoRuhoJ61wtf9/0z70R2J3wEY4KO/NEQ5nt+9ong=;
        b=y08UUidSdsCQVktkOeU9gjlhI9JcRlMb6VvAJvp/w56JmTcU5zdkktxEpZXX9VeuJL
         u3a9OLaWn8hTKxd58tl3l9OZmO3/EaYWaEZDX4H581QFKbbczC2m3YPax8ZJNSW+wksE
         +2zUcimr12XqOvtoLsrvJgrNdWaLR3IAW5lEOaQHp+3pGZbomS0ERZvzBP3kVoBAPQpy
         VhJr6pXziglwtMcBdQ0JwnONijPLwKUz0Sx/YiVz5kV4jQCquPic+sqs2FijIzfezYfG
         PVLyIOwOjertolp50c1kPH6x7SSKSxuEmmkAtHXSUVqY4PJpiicMg7cPGzEuEZtvxZ0k
         0z+w==
X-Gm-Message-State: AB4q+uHuhuOvs48uV+8phFvEXQ9B36HhHv6/7skxUZmctLdaHEoMvxWm
	ufqraUB8iaLQMPtrKvy+hnnibI6HM6jRVR6QCdGLPV2zVAyLJW5cfCtwr26JA/X4Hqlvaxe3i5d
	g84p62TQ=
X-Gm-Gg: AZFdTZeP3kCt9WSteYDJcVQrLsd7FDL76MGjWBYY/6Hs/6VFS1OWtGSICfdnK9/n3mD
	cE0k2uECPZCKEfoe3CWDqT96HLVcP4RLMctRE2JyiMNJjo94C5UxR3qhU9NVtqVlF+ae+Z03qNt
	FKvVfMjVMh5SuNcD0H18UAmbP111jexfNqsBQSt25JZRkXsOVto+svEzyUyXL8BXmoaPhU8m8yS
	UtJVCC6ZOgeXMH0TF1l62PMiOCbLQSe2N27tyDrqYLL+sa5ljftxuFE5zDHBkQiJ6Zl/8uDd+5i
	ayJNS4zGad00pOSQMSZ64l++4e8s3DGgdHjPTNj2y5iPguSiw7lgM3TUDDvYrxc9eYJ/tL52uG/
	ikplda+6V+PkXur3b+lWNmTES2VyKeuLhrQV8hn6S8DWYK8fktwnaGNNeygjmalujbKVfok/jpk
	BO011DlCL84PVppdIh8zRYw3BDejbPAr+V5u46v8lvHyVxWGc9ezhR95mXRbPnQ33qokMbyof3E
	QIyy2llEuPVTLJtshpmAM+j+KUFDxae1yfXgMxgiRR5Ii7SLzuEBVoEuZ3jUJiMayYxSbZFRXnq
	ZTkk6s4/mKDzxnqYNRTu4RIjEGJH+L6Dj2w+4x/nGTVlrMPj0TTYkbE=
X-Received: by 2002:a05:6000:184a:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4effe8c3a0amr6788204f8f.15.1797972518949;
        Tue, 22 Dec 2026 12:48:38 -0800 (PST)
Received: from draszik.lan ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm1011714f8f.0.2026.12.22.12.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:48:38 -0800 (PST)
Message-ID: <5287bc44fd3ae51458197a85ebcd58985b55e743.camel@linaro.org>
Subject: Re: [PATCH 2/4] phy: phy-google-usb: fix UAF on probe failure
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: google-soc@lists.linux.dev, linux-phy@lists.infradead.org,
 vkoul@kernel.org, 	neil.armstrong@linaro.org, olteanv@gmail.com
Date: Tue, 22 Dec 2026 20:49:25 +0000
In-Reply-To: <sashiko-outbox-284917@kernel.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
	 <20261222-lga-usbphy-rpm-v1-2-e94f1ea817d5@linaro.org>
	 <sashiko-outbox-284917@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-22 at 20:17 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does moving typec_switch_register() ahead of devm_of_phy_provider_registe=
r()
> introduce the same probe-failure use-after-free on gphy for Type-C switch
> consumers?

Hi,

Thanks for the review.

This is a known trade-off of registering two independent providers
(typec_switch and of_phy_provider) when neither phy-core nor typec/mux
drains existing consumers on unregister: whichever is registered first
remains exposed if a subsequent step fails.

With this ordering (matching other drivers such as phy-qcom-qmp-usbc.c
and phy-rockchip-usbdp.c), the remaining post-publish failure paths
(after patch 3 also moves runtime PM setup ahead of PHY creation) are
narrowed to small GFP_KERNEL allocations in devm_add_action_or_reset()
and devm_of_phy_provider_register(), whereas typec_switch_register()
can also fail in device_add() and previously left the PHY provider
exposed.

Eliminating both windows completely would require either
consumer draining/revocation in the frameworks or custom deferral logic
in the driver.

Cheers,
Andre'
