Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803058;
	b=4PCYPFyqYIIkiMC9s1LcjgRK3BASoQeYgCedj3DT+02wY58td7Zmghnv3MX/vkywmBBz
	 2gST/P0Gel0mCPvN+Z3InFSMBWild7jn3d7goaeLDhqNUr+XVLV7uNhMt+/hrhJTK+1lw
	 /6UdgFjF8dQXfS4yUXwbAafLyY1LtE4XjWVGtQUQvsz8IJDqVjgCYc45C3ka/Pf6svhAP
	 Ji2b5C93Rn1qbwrY3nFEUQ7+LG1+zkcmGHx2BNpKkkXIV4rC65Nkxz+XplQVW+FMz/ELA
	 32QhiYAamUaxcIXPcuHqGgFsu14u6hpN0kMl1yOE+G/YGoqmXfSTMrqCoEHfgbxnbhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:X-MS-Exchange-MessageSentRepresentingType:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-Exchange-Organization-SCL:
	 X-MS-TNEF-Correlator:X-MS-Exchange-Organization-RecordReviewCfmType:
	 msip_labels:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3Sg1qNO0id/qt0CUbSwY5tb93FeH7lWSS0fq3iz50Aw=;
	b=QbCmDWhEmz7P6oB8NOhaXWFXYqn/frYRtuDc7O4MDzRJrB5aXxhInj/yQCjp+VxXiUqP
	 snZKqaHNhzRLGGl+5zux62yBNXMl5HGXQVX1Pi6Yub81OBbPYy/m6hH7UldLJhUDQgeZ/
	 kc4opNlZa2QB6FJmMK8rxJi3br6DccFHhHcgcX3wKIl/MOaphWcwLtXwn4cOo6+ULGfMC
	 KQPzdhZD++AmJs4xVqn8EqhXLqZuwACrYfgIG3FZaxUsoUIILkuNFZ48OE0G8WaBjIlDX
	 mpmJw1qLU88sqBXyDMqlPOTXrIDD8qHRJllYzO6LLV13VdrLchtaytIAzHIztQzZlrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+Lb8CN8;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8FF606A687
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 07:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8FF606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+Lb8CN8
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b5981c4834so4284077b3.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 23:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803057; x=1797407857; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:msip_labels
         :content-language:accept-language:in-reply-to:references:message-id
         :date:thread-index:thread-topic:subject:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Sg1qNO0id/qt0CUbSwY5tb93FeH7lWSS0fq3iz50Aw=;
        b=r+Lb8CN89wA0ENKNV7jjRw2ZHymuXJOKbINl9RKoO3bGpscnQDlFDus9tNCMxRwSw7
         VX/ZrhyFKcU2ONFi6ZYakJDAR4qt7vUcT0sLhqaeP8wOT3oPAHec7BVKSLvajKSobtcV
         nTeq0msUQH0Wgw3new9aVKc10cs1HbwDkzL7CdLoahS6laQF9bNCuNnYfwvgRFie+bVY
         KOygXSKKb+esTnyhFllE1xQoyc3HQyvcOlkK4zc484Wo/1VuZEYNETLzzaLbtJ3fDbgU
         Ul2Rys+eASQqluBB14UvED9v5KGR7CbhF9uunjeKSbdicxHyKEdr6u6eXb9P2s6/xFeg
         ob7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803057; x=1797407857;
        h=mime-version:content-transfer-encoding:content-type:msip_labels
         :content-language:accept-language:in-reply-to:references:message-id
         :date:thread-index:thread-topic:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Sg1qNO0id/qt0CUbSwY5tb93FeH7lWSS0fq3iz50Aw=;
        b=hlI9OYuAKZE8FLD5PUQ34BZ/ei+vFbdvfTPaq828EtYdo8qHoUDIbUXgtI3ie0vHSM
         NGGMKMa6H+KJnX5N3bBHfRrLraPUHUOzNQ1Xn7dbjZ48ktQal1J2Ruz2XsNjmW5o6tHm
         1ZKZjO+H6ssS7kBu3qNLOLmk4JsT+Azxy49rUa+jbAkvt4Lih2YlOHdzjUWdKHNLe0yb
         XYEJV1A5td0EQp5awLbp6tT96WWMGQT2Yzvhcg4+FpiyfczJrfmK+mQb9UdAOaBDz0ZI
         1QvOYp8cRzB5+8F935j6cEd8CS/OC3hEz0E5gCO8H5c5Rx3HNN3UvUxeHkL7OzMkGPeC
         1Nvw==
X-Gm-Message-State: APuU4Z835c5nU4h9siEs/jlEZ36ehu5vpIjvwgHzt7Tmr6RLr0pbV6oM
	ZX+e/CpMEHib34Z9QhHf5DLf+mPQAuGPZCUj/AFaUrFx80D6NyTZE2a8
X-Gm-Gg: AZFdTZdZ8DhrVDUnNM/1Ma68FWtXEtGWTscWFuiLFINIDOya9rWrBjrrVg+E9l/YF1Z
	M79/HcI2/+JJFqkL4EsXDBRahvtlvTGZnW0MzkUZ8Zn0zCEttBM7bLpo8LgPYUKmN8O2YClEN2l
	cr/G8J8rx0j1HI8DVJNXrvJ6gWr43GE+rxz//FuXGcaUNa+37MZ4oOXlkbKan6+GYJX51GzjTD6
	u3YFDmvW4kGJOvxSvElSwQXKKSSje0rE9wSOU3GeIGeUo51iSm+9wln+zWLBlt+E6uXXTGktetp
	C9Uo4PSg3pkKO9hEDvld50Nmq32TomlAjLII7Ei15WkhVIiLCV4PjMy6XJjhmcRzGXYgXRacMUq
	od0AnezJJL7bieRL4YjfQmPJyodJhummlRbPoo9UOfDGoq/7XgDVG6jHykhC1Tdn7w3XlyJt3DG
	vxng5ds9Qed9FphQPpzHM2aQlp0a8hORl9WGVG+5S1WiQcbbGXgQUAjaxu8lWDKT15OQHSnQE2x
	7hCBtZWZMkr7VzNNQRJHbb8tfxlEiQBD/ni6cXLGR9s8uINscgLed5xqH40s0d21q5wqs1WjB5Q
	pH2Q3ZWXVYTBstjx9F13ZXvn6IeVlMnU3UtrgpoK7kDNpTupWBxQufgj549QvRXHN6VcICXaPAA
	7eegpX0kNjnrJyePXGWi7k8c=
X-Received: by 2002:a05:690c:85:b0:8b5:ce8a:286b with SMTP id 00721157ae682-8b735a4620fmr9866167b3.11.1796803056684;
        Tue, 08 Dec 2026 23:57:36 -0800 (PST)
Received: from SE5P216MB3426.KORP216.PROD.OUTLOOK.COM ([2603:1046:101:402::5])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364ea303sm6922517b3.4.2026.12.08.23.57.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:57:36 -0800 (PST)
From: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, Thinh Nguyen
	<Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH] usb: dwc3: gadget: Propagate start errors in soft connect
Thread-Topic: [PATCH] usb: dwc3: gadget: Propagate start errors in soft
 connect
Thread-Index: ATQ5ZS1jf8s11KNe384z1pvuGoTc5TU1b29p0PLvZo0=
X-MS-Exchange-MessageSentRepresentingType: 1
Date: Wed, 9 Dec 2026 07:57:31 +0000
Message-ID:
	<SE5P216MB3426C9CD3D296DF8440E016AA8552@SE5P216MB3426.KORP216.PROD.OUTLOOK.COM>
References: <20261209-codex-dwc3-soft-connect-v1-1-c939058c4294@gmail.com>
 <sashiko-outbox-258285@kernel.org>
In-Reply-To: <sashiko-outbox-258285@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-Exchange-Organization-SCL: -1
X-MS-TNEF-Correlator:
X-MS-Exchange-Organization-RecordReviewCfmType: 0
msip_labels:
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi,

I've made a few changes.
Please take a look at this patch: [PATCH] usb: dwc3: gadget: Check for EP0 =
enable failures

Thanks,
stephen

________________________________________
From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
Sent: Wednesday, December 9, 2026 3:43 PM
To: Stephen Eta Zhou
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: dwc3: gadget: Propagate start errors in soft conn=
ect

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc3: missing Fixes trailer for unchecked
  __dwc3_gadget_start()
--

commit 2d26538d8ff5260e9e6dfe50e049e37c550cb0ff
Author: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>

> usb: dwc3: gadget: Propagate start errors in soft connect
>
> Occasionally, EP0 initialization may fail, but the subsequent process doe=
s
> not check whether the EP0 OUT and EP0 IN endpoints are actually enabled i=
n
> the DALEPENA register.  As a result, the DWC3 controller may still enter
> the running state even though EP0 is not properly enabled, preventing the
> host from completing USB enumeration.  In some cases, retrying the soft
> connect can successfully initialize the endpoints.
>
> This change adds an error check to abort the process and return the error
> to the upper layer if EP0 initialization fails, allowing the upper layer
> to take further recovery measures.
>
> Signed-off-by: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>

[Severity: Low]
This fixes the unchecked __dwc3_gadget_start() call introduced in the pullu=
p
path and later moved into dwc3_gadget_soft_connect().  Should this include:

  Fixes: a1383b3537a7 ("usb: dwc3: gadget: Restart DWC3 gadget when enablin=
g pullup")

--
Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261209-codex-dwc3-so=
ft-connect-v1-1-c939058c4294@gmail.com?part=3D1
