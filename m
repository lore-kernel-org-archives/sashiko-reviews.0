Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798888310;
	b=WBP+PDrYw9kps44Wpse06YFrPvHIKr3FdiWEjfVLgDyvqvkOBcToK2E7sGpqrVEyJP5B
	 S5dGaaME6Qz5L0Fp5RMVR3YO+cMvOlJCBT2xyM2EfMY29dVGBpmf0/hKdxQk1SgD73B0x
	 ay2FoeuQ93klpVBwyaOyvb9XCzVBmRhwTgZPOF45GPd06uHtOQAyHMRiDEpUoZYtwSxRc
	 D6ZCogS4aD0GFv9suzKab2oACiHMdJkWmCo7jHu7EsQ9MqstlZVKcoc2i5nKULiSpUMqz
	 NfjcSI2Js3tW7d9I0WRSi5D7Kna098Zpw5KxgViKzKUcwK4EOx4kpAAiFLorvor4Nag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=XeLoSr7u4V8F6UGwySIt8rHZENh1jza8KiK43ulmYxk=;
	b=OVKZkBWoZf7MQENIm8QTlMU9WLQo1k416mdbQ0wEkCbA7UO2BCTttS3dILEa4bYS3uXa
	 KkprbV22CW0E/hYd6l9wH4G4MocQsaJpPEWGNAetDg3KGFbhcLgF5APJ2ArKI+hfVRCHN
	 5qSwGa2j3qJOM3250EGYYkQE3OrO0NDS6nAroLziQfUMhc7QfnOoNnaHZZc90EPqp/YUt
	 cThqYUXiH4MimQU2TbTddK1BrMzk/gAIfJEFAGgJsZt6lkB3G+1UEUoskt8Seytci8oPE
	 m3v96LvdgczRUjGW2HhKAaHSO0Y4xzXPUetgLcdnmaIxLeyAf+Vyu39uzXjoTaL1D/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvMoqaHB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02EA2606A683
	for <sashiko-reviews@lists.linux.dev>; Sat,  2 Jan 2027 11:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02EA2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvMoqaHB
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-7309ee564feso6198156eaf.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 02 Jan 2027 03:11:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798888309; cv=none;
        d=google.com; s=arc-20260327;
        b=iz5YVG8JlPUNVcZJ9ySItzIKvk9rvyfDp2pSZk55vquT4gcRNVC1n0qg+BpiBSHGbh
         Ewp+w1YUmmU6kw4kZWDs38aK4T43Y5mvrVffaNjVE189CE1kn9nZRPv0BsRGbLXZKya7
         pAHE348ejLB0dfeVx/GT7k/IKjh0i774/TOHZ9S0eXyQdm1+yyQM3S1+s5rJbV346/kC
         1N3orLdou5i/+lPSDVa8CEu4LynrFlS743yPsQuXwt79/n0wUO3cY7bBhyhB/qYJraIY
         QGnYsRkwU/P3cWwvu7OkahnolSlVU+kL+wB0V3RO+2rvEsZa+goTRHfYkiWXTc01T9b3
         TtRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XeLoSr7u4V8F6UGwySIt8rHZENh1jza8KiK43ulmYxk=;
        fh=bzS4lM/aJPXUVVzM7ZXP2ar0QUo2xn/bvWtI5toWN9Y=;
        b=H9djy3/unTq3zuV8YNGw5JZe65XAbs8B7WpcRblrgIuLKYe5rxAvgueqP1JAiU8qkE
         rGbHgNP16aLAj6EKHoDFzbv/co5sPiU11u6EQTY66lxvHFHJnccmXGNHKwNZIl2Js3Ix
         +kcfzcMN+nKdvdoeHKzCQsJYaALiYGtrL3ejq1MQuvHw1r+gNcWfIThga9hgHwYm0lI3
         YbEg1c/Mw00Z5N/QFGgNHWbTWTWsXgWC64aAJ5Koen1C7hfnOsFWs/up1V2fUnGkBm4I
         fyQqsLFlbXt3H1iy7a7FWoDxsPC+0ZoeFNP5D8XwBzZevC2vpDrPieyAYkVoKCrmLyde
         XBIw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888309; x=1799493109; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XeLoSr7u4V8F6UGwySIt8rHZENh1jza8KiK43ulmYxk=;
        b=XvMoqaHBORQ4f3DyVKlMCgt6uOYwVp2zd43YQ4/oZbyuOzDvjEjzVg3wDXk7rorNP1
         zvx5ytIv3hGJepCMFN5hVvy+PpEVOrz8rUpx+XUz9oUX1FEZxNtUCjRssMLVtaYaH3dw
         eVMOukE7gk769asCLJWlFSOH9zWgviyS9CONG0m+CsDk8V5ASOOBkOndcaVmDDOXblyf
         s5RQrYzBkt3cWSls/8kTJTkWRbVQ/WBXVbPDXhfWlA1cP7J/ShNh2aQqhsFM6lKtCAI9
         pHReqcc/ne27NftG+Dn8cJgnLRRNV0Lb6/3ls7wXLXOFEvXOrIy3JfN9wCIMihqHjAbL
         4RSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888309; x=1799493109;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XeLoSr7u4V8F6UGwySIt8rHZENh1jza8KiK43ulmYxk=;
        b=1RfYSNO0/OFsyV3fSVe/mqMT7MPq2/HadiduvVfWMlV/FySxAkrBrg39Qn7u2zmZ7q
         otSOTLLivlYJMdyt11MM9B8F05pJO8DMffEG7MYC38wGVhgw7p1aEiIBrU26yJZHCFUZ
         yTSFym8tYheT8gV6YREnhICQkfIvCd9uC2JF8xagvyN3y0KOUod8+CfGrkmTHf/R1Wao
         ebB2aysDdKWEZq+gbD6BJX6SRpm50yUYYRJzoRjIS0x//Fsi/t72wvFanrL2XFMRUpai
         pi/1NYIDvQ0VvifCncOpPuZBuVrgF+tJF4vDxfeSxv1BUIU57pfObkJ/kZtjTLjPhDVV
         VQLw==
X-Gm-Message-State: AB4q+uHBXS4aw73vZvAPJjtoSe0snebP/wzewM/FId22L0Gftl7xnpDO
	lroLYjRDYr3WkHLaHUeHNSGdv7qebR0M2eEfyphDBP1Av0g20Wm/OL1Boiq99qTZ6WrfiooZi6x
	0ve1aHfIouIwKbkagCdbXSrylGvASSrGY/JCC
X-Gm-Gg: AZFdTZeNEecGhE+PQSASOlVEriyIlDX1dTrscw6NZhWqOQzIYjDEsfXp5Dz7oW7gl/1
	uOriQReEs5T0q03dEENbTi18SZuvLp0ZNRr7mV2oquX8X8EgqaJeSRFzGu1lf4V1snAGw4MQVnf
	xzDWcmMqDyfWNA5qoTifQDiRh9KVRlg+exXBm8cIQ6xf2m44OJgcXIv2XXD9ghxWjFhFl3gKe4S
	CFoD0iH15z5UInkVYYkhVxNsEPTSQJ4avEB1aUV2ITw94UrKqJQ+nFCW9uYQqvoX/RKzMeoCn/H
	rYUAxOXzGF0ob+nU8Z8HSG9BBgUH3pljjbaHjcMhvHMFb1e5SZ3TviCtskaYjVd00rdxVguQdVB
	i5QbdJguLcPpah8CZOkBCM/32bSU5+y11ZgYDKjc16YOZBxC+gcDS4ijNWa27kJmWyHC02xJ07/
	it+tl5N3b6y0tq
X-Received: by 2002:a05:6820:1c86:b0:766:ab2c:2f8 with SMTP id
 006d021491bc7-766ab2c0593mr2074630eaf.2.1798888308703; Sat, 02 Jan 2027
 03:11:48 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20270102104605.68741-1-devnexen@gmail.com> <sashiko-outbox-295330@kernel.org>
In-Reply-To: <sashiko-outbox-295330@kernel.org>
From: David CARLIER <devnexen@gmail.com>
Date: Sat, 2 Jan 2027 11:11:37 +0000
X-Gm-Features: Aa3M54o8lpdbonVavBPDob3mpbu6Z2ojvDu3liTHLZtFpDXhFMkZxJHce2uRV2U
Message-ID: <CA+XhMqy95wTDG1jqMEE+_c3+0+HqwSP2+iqWUKWo5GQ7bWPC6Q@mail.gmail.com>
Subject: Re: [PATCH] tracing: Take a snapshot reference per function in func:snapshot
To: sashiko-reviews@lists.linux.dev
Cc: linux-trace-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Does this leak tr->snapshot references if ftrace_count_snapshot_init()
> fails partway through registering a multi-function counted probe?

Yes, but that error path is already broken for all counted probes. Sasha's
patch, reviewed by Masami, fixes it and drops these references too. This
one should go on top of it:

https://lore.kernel.org/all/20261229022653.1252141-3-sashal@kernel.org/

> Can tr->snapshot overflow UINT_MAX here?

No, the count is at most twice the number of traceable functions.

Tested in a VM with KASAN and lockdep: the WARN_ON() and the stuck -EBUSY
are both gone, for snapshot and snapshot:5.
