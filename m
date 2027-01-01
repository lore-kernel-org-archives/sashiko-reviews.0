Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786516;
	b=YKIlp74kwD5xiKnDoIubdPajGUDDoWxd61utByhO1HotlJfgCS3+VsYiXwwswI8X3Lyq
	 UQPMlxczA1swwx0XviYiZrzx2+ZX4F1oEO+tSVuDQs4MtPY6ygvWK9mJNp9QoIpmOszQ6
	 b6Ht/48k6jGEmmz7OLX1cD++/8GTy+/tcFw4GlZ7vsyC1LQkkNOI9Npik5wyM8yTrBz4e
	 gI7l465yM2c4ipznqVO0tlD0zO5R/cOifg52YUgTMtdGbdj9sEDGoY9TXN7pfeDqOr9l3
	 3M4D4eZJWf6hHAHSpHsRxlSmWHmFez1BpO2JPnva1WPFa2N93pxCoLmJbnaERT6ccaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=s4mH+2ih0EBPv0KANslb0y1F5glYWU6oOuN58DdIEBs=;
	b=ZD/S/FQGSVAENzQorrqUs6UrIyclQZNiIqvcov/InifxSSNL/eUG7YAYKIAWEP/pgws4
	 umYYrjNNDwI6rYz5qP9A2CNVMVzhHTUHDGwTCVOmlHDSueK7dquzxc4jCos4yhomhSyb0
	 bkMx05YsLh75ByMsPt6mSlLol1D/Po7/OlarwDd2zfQ4wwIG0nTWd+usvuNewK2A/eRd6
	 3QxEXlCGFK5K0pQczfNC4FMT+uhgoJWErM9+2zxJ66P7RVVbvP3uJiBXK8uTSA66M9FJ/
	 kwBeIFMNgyYg7WEg7WKfcF1wsgUyEP6M67EseLFi7pKneQsYRFxkKg1hiK7QdnTP72w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ccNyCVC1;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D56F606A683
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 06:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D56F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ccNyCVC1
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so10171412eec.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 22:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798786515; x=1799391315; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s4mH+2ih0EBPv0KANslb0y1F5glYWU6oOuN58DdIEBs=;
        b=ccNyCVC1Jvt8bD+OG0dP5pYbvY8b7JgFIk19ZlmfzHifelPro9hUpGPEcuwpFLz56i
         EHgGFpWQ4KWwEC8Hv+rTrh1vcHxq6vTAov+O4rxqLMen0FXzCxVk53UrJAp0zYt6u1Ir
         m0Dk1tgE/+4lFEqUfpfq0Mk4k6jBht0+uwUxZ1vy6i9Ir8BJFcaJjkUP2jhjs/34uxBx
         l7wyYrekIckmv/UIDoKqKQSg+XRIMaRrN/QbAKku34AEbz4g1nfbr9tD9b0Sv16/S6fF
         L7DszmUd7k2ZrrInqQWOxRTkZLW+OD45b1bzQPiDPzYJZH7o9Jmm3JARf95cjhbXoQ5u
         9Jsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798786515; x=1799391315;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=s4mH+2ih0EBPv0KANslb0y1F5glYWU6oOuN58DdIEBs=;
        b=d2p/NTd2igB0RNlMBtLOrpWAcUtMOXvrDwOhdatXW97NquA1sZCpIApJkVXwmsZ+iO
         DLa6XcvEaqLKM2fYX2q+k6OlyTWavRKpPlZ9uJ7USwAU1H2ceFR7QC9CNzjBDUZEX1OZ
         uyz4PstJ/OEgE6xJrZGjfuzLQoBkRT4RMgdOlaf0UjiGYJJPdi55WzL/ZvOZFXQCKonG
         9eyOzbF8uEEqq1+qQFkhT4s/GD5Ku+q2EGQEPOVYe/MH3I/Xx27fEL2P8c2p+J4ClOWi
         aS3zQ8bKO6ZG5WSY/15DQdWSP+vK8oFU+lHCYYXxhVB7VYjEIzXPLGIaTxr4z9xwUrTs
         U4Yw==
X-Forwarded-Encrypted: i=1; AL+hErEWmY3T5MZ3DTiLjHVQjsiQ5TJ+GMaGWy3yhOXCWZ8xYn2qAKaK+h3cNYVg0E3AvFqDfDnjCFMQh2EzOqGOJa4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFz9waCJOzHlMFM8jNe56JRwRcnpahoFrbDtdC9TFXPCFZsYPe3
	Y5f5wqzodEAnEsb97+KXzXmsl21FTmIYNj0zCLZ8BB02hSHIsHcu1NPb
X-Gm-Gg: AZFdTZd+kH4PtR0aDbYsx+d+1XhFb0tWkmIoBnKecDm2y45L5VcrX0GuRNqPZL7LZUF
	uFkrHHLLyTZr9By3NnGjb1Ss7Ih1rJBRo3g2dr+17ZTLndhmGlqqbhL1gL26UU8EyJf2NiMgeMw
	GKKPXFJETFI1B5ddNii0fnPzB09+tsHxcG3Rr4KYyWiGE6AwhCvhaEvtyuM2LZLY43S89qGDoBs
	wHYrrgFUp0xebaBMD4YhH0OzOExCWZvkLjV2Sv8Qb4EkRr4kQvV3D2uzXfAwKeH5Dv6rwpcUjqV
	DY6ACZV7ZWMELKcn6CfLGgErN07bmBtbP+gnucL6cEUiHVwTIpsnuIrHqIR4K7g736QnQtlXWV7
	0abp2tTr/pdiqrTm49Xr3XJexuzUhzTMJFakPvtLy5sHc2zvOJ8HJp0VnmnnxY3G8FTfgxkI+xV
	/xFF5eTmgMBWGyoUIz4WmcGPxQTwqnaTKgBZVUuyCGkFDFzj11VdZ3bzA95EUwpoAYHD/NdQ6GI
	AKBaffgKvV+qDDZeuPPp1V+xc6inG8TiC3NYz3zseOW28e/+tLNDLubATQESFT8saGVsR7UEjXR
	lniiUCdmG9F8RikiWe9z9lrDZo43l4ZaeFy3DdBu+X9CvImLGs8Uwz6T28x1giwLS1qKKoMR+5a
	UOQvSWgv+VH1YMow=
X-Received: by 2002:a05:7300:fd13:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38b27a91a5cmr48925509eec.32.1798786515430;
        Thu, 31 Dec 2026 22:55:15 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1b41:9285:a955:108a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm76822448eec.27.2026.12.31.22.55.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:55:14 -0800 (PST)
Date: Thu, 31 Dec 2026 22:55:14 -0800
Message-ID: <fc41db3e6f8c500bfb72379fef5e91e0@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Julien Barbot <julien.barbot@gmail.com>
Cc: linux-input@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] Input: xpad - add support for SCUF Valor Wired Controller
In-Reply-To: <CAMGdRhH8e9T6JyFEGYOtopsn59fmEcYtVWEaWoqeLuzmFmwONg@mail.gmail.com>
References: <20261231170206.3133-1-julien.barbot@gmail.com> <sashiko-outbox-294107@kernel.org> <CAMGdRhH8e9T6JyFEGYOtopsn59fmEcYtVWEaWoqeLuzmFmwONg@mail.gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Julien,

On Thu, Dec 31, 2026 at 07:06:37PM +0100, Julien Barbot wrote:
> > Should 0x1b1c:0x3a35 also get USB_QUIRK_RESET_RESUME so it recovers across
> > suspend/resume?
>
> Do you prefer to have it in the usb driver or in xpad ?
> I would prefer in xpad. It would be a new flag for this specific
> controller (or other controllers with the same problems), that adds
> USB_QUIRK_RESET_RESUME, to the quirks field.
>
> Tell me what you prefer.

I applied your xpad patch.

As for USB_QUIRK_RESET_RESUME, drivers/usb/core/quirks.c is the right
place for it. It is a device-level USB quirk, and keeping it in USB core
means it covers the whole device regardless of which driver binds to it.
xpad only sets it for XTYPE_XBOX360W because there are too many vendors
of wireless 360 receivers to duplicate that whole list in USB core.

Thanks.

-- 
Dmitry
