Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798409641;
	b=pkFcfdL+S2sReL5Z3P0Gc+z7hugXUdlMrcQAL7qqmb1dP2SS3K52/ElxT9F9WrmRjbh4
	 3bvyYF1ZxbCsyZkDQNvE5YOjKpBqLFF8XdEQ9Bph7DjJOVddOzSAooAMasDSfypvGRUCG
	 wDBxJ7FtnOPjcALSb/V4/fWipp+sJ89F4jXFHieBSecYGuiGKdTAyz9+C0JbLb0tHPYy/
	 761eIbT8cZqF72q7SpkfblMEBE7yIdVIUwoA2yz68/V57RRcKq2hSz07GCGNxiULj8Mm1
	 tE4XwsqrymWdtQdWD5vPTkGxJ8ifHK4COYICA3iaz79h0AG3ycstuR0bJTJFbXDzehQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=K9tMwnIsbdQBYvxpJm95xVBx5ch32Q6Jz3CfVVaFUDc=;
	b=v4ufBoAU7sV3rXvpMCUw30Cy4X6CYvpID0uiB1k9/hAznu6mWf/lYrKTldEYVt7ZTxLB
	 8/GuAOHDO9AG5ROBeh/86q80KlT1OKp+qwz/kLpEpqN0EgHIYcS5xk44HmnxRbbqLq2Gg
	 fFBJofxnmp9jqeVNa2zLbDSWF9kpdurAIQ7ZuqnixrFbuVfuySJtv3gYikehe5MKeg7S8
	 DCUgKDSbsSVR+S6Dh/AxPtY2+7f3Yk+WRyS646tNyN/ScEaQjd5SOVue5VxfmdLumYMyW
	 few3BY+AqLOj3gAFJtN55mS1X8xoHA0MRlyF/t9mree5h2Qj8aV27TGEJyUVr7Sj+Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ad+V8syF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413CC606A31F
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 22:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 413CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ad+V8syF
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-68253fd6136so469634d50.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 14:14:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798409640; cv=none;
        d=google.com; s=arc-20260327;
        b=R+Y3pXjFS+yeHAH6yWwZIqRBj6Tec/lJiPFSi8Qvm1V2dX5sJ6IHc1N42atdGMhqoT
         FnvRLDMYMthQ/bobQuwbsjEbpL4Jl1bvoOfbVt4rEdOaGZG1LSILHI4+mFp75bbPi5uh
         mQn97ZB9Bk6aA07kiKHC5pe5zAIWZA1vmq0jqLjlmZ4evP+sd5GvTov7mKYvk911P9UK
         JKZgdN9hz9KG+xAVCOkD+nD7g6cWxmkdn10rlT/lRv/BhJtWl+Ad6V6VW9+v7PJJy7hJ
         4VFyPt4GFcgHV30DXs6r9rzNcHI4nt1jEXbD4ItdQNsL9XOGtc/24rINsCPjp/9dFQU3
         AUrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K9tMwnIsbdQBYvxpJm95xVBx5ch32Q6Jz3CfVVaFUDc=;
        fh=mUOXOjEqMMzPZ3TYaOJmjHGy9TV3sNktXa7kH5B09Qw=;
        b=Rj8dN9VTdBpjuvUfoCBs/PeAq43FD6CUBhP3n4hbaNceltj5VhuINcHFvQlTZmZT18
         H8ttDcut9l07i5eSFUd7rDCbhTQTiRKCD370EEsKYzlWuRD1N+n+4M+ylFPgF1EKLUaf
         AHkuB3HyvH5AWwVwtZ1wbVbiVOOprDjIn1G4dEg0JJzdbbvzJ0jpiMZ8jldBBVPXjGqd
         QCHosxxq2nXzNChrLSZ47S2TA8VtGkiivdX1OkgHgna6vnnBd4rlLdpUPhwEeGIBuWrd
         bUo3ZaNj5nBMY5wVF+2aD/Q5xY3gA89G1dQ9N3bFmLf78AmtkMyIp4i/g9IixY4nBVcE
         1x4g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798409640; x=1799014440; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K9tMwnIsbdQBYvxpJm95xVBx5ch32Q6Jz3CfVVaFUDc=;
        b=ad+V8syFzCjRTdMeAjlZePrIu4HLYnUqp0Zbv9cV+vnEjwFqxwV0H0FqyG82WKrqZc
         Bc37qadL4y61VK0fYVRkiHQ63w+VGJn5N0349kIagRK0uGXcQpd8AmHhoOYwwrzJ5D6d
         Gv2vZvtJOAFRX5qsyFE7XBrfrwR8FU2/EZ65+Ay9zJJr5NbQ+bS00tPU62ai+jKkT52O
         bpTK//Kvw4+b7JhHsaKOniBsP2Gy1ilEDDIcV5o1iQvUNTBvAdTzYj/c+arg9AbPQvok
         0sTE8HT9FHNBYUO5mTdhrNlAFkaU0eL+GsB9kuIN23U62agdEb7XrlFyjypR8J4xPgNc
         KhKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798409640; x=1799014440;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9tMwnIsbdQBYvxpJm95xVBx5ch32Q6Jz3CfVVaFUDc=;
        b=EKTRQjzT3uRK5ubNbSeRlPplSPTjJDowxMJ1J3vJ0hu9aLgaxAIERCdWAvQ+/cuAxF
         v7tjleHPoUx1a1uCyXZ3F1KtJrjhnCO2sbmZ67AEu8nY9wMUy17xWPk24UDC3IcDyux2
         wbMhfcCfFSm8WT9UpWgOVqHhmuszNyY536I8ED3xnPSYJ0ZDGKy1YVqoysvOl59HhBIp
         qFAy2uVlnO3LQr623gha/aIP0aL5/wTH8sh8rmO5cLduwXF/O/pHtSz3jh3oWaaxqnot
         7z+fXGqm5DsbZ8VeRVzY/LSeY33330dmsiFTX2ekQ4pmf8r4i0e5tEGg5ZaXWaFwxzzw
         xlkQ==
X-Gm-Message-State: AB4q+uHPzGncmwJKEuESro++NtyCobkzbpr3yK8+R6SSZzbwGGnHDg8q
	Q8tvMfKM7yvY4263PrE/LOIK3Zps1uoHMZd1ERoaV5Gz1CgX+66ZDa9bPMi7WaOxsFZ4AdCK/zr
	bn42E50BDNkelzYMa/MroeYxeZGH1jQ==
X-Gm-Gg: AZFdTZcwTccOQ5TiPKqwSD73IGhXUVPkxTtppLpzDt+veoZqj2KfqlZ6FA97342sg1P
	cVzqLuZNMnx7B7BYSTGz9DEmDFaSiBUP/AvkvcRZdmkCVy203W2ND+Zxu8CK9atxbFvbPsJIXd4
	XcWwXaBI4bcAMC9L8zBGo0sy3QmcnFyktrDhhP/nG+ddkLZShwk8E9b/MtQ/Ohux8b6Gk+cpMDk
	brNeHkfxzg7pQV4XAB075Tj77Gs5OEu7qmZ/8yN+aNy2tvW0mxERnIQqQhJpNm+PqGHF2wFV1Wn
	/h0V5SRseFmuHF/mjgd2xRurYson6TlQSIKLzeMGPTCjZcp8rRGNI2c6lfQdoIwIoBGmBJSG4FZ
	Q7hoe9kjtIEYMZL+2XRVtmCc+tXlDxWwzxB/ScW+cNB2+zak2q5iY2oQOwt9eLh8mQxUToZbEq1
	ZsV6W8g3dGe8SY2/3ruZ9GZ3LFeOjlTIG2+lDg
X-Received: by 2002:a05:690e:4804:b0:682:2a6b:33f9 with SMTP id
 956f58d0204a3-6822a6b3a6cmr1675873d50.37.1798409640338; Sun, 27 Dec 2026
 14:14:00 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
 <20261215-musb-sunxi-unbind-v3-1-b3c338e97f5f@gmail.com> <sashiko-outbox-270100@kernel.org>
 <CANxy8yTQMV1n8Qnx4Du-QnsHhxvQQKkeYMsFYvSdqCCoBcfNDQ@mail.gmail.com> <2026121759-carat-promoter-daf9@gregkh>
In-Reply-To: <2026121759-carat-promoter-daf9@gregkh>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Sun, 27 Dec 2026 16:13:49 -0600
X-Gm-Features: Aa3M54q3zOkj9udySfCxCD1Uq6qnenENGvcNvtqw6B3qCjjB39ttUO5yBYCtmyM
Message-ID: <CANxy8yTzXOEh7KwHrvca+2t0zaOL0pWQaRhPcOC2L5LVajjk4w@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] usb: musb: sunxi: Unregister the generic PHY after
 dropping its reference
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Fix it up properly please.

Done in v4. It moves usb_phy out of struct sunxi_glue into a local
variable in probe(), and adds the second Fixes tag:

https://patch.msgid.link/20261218-musb-sunxi-unbind-v4-1-4c3edb431010@gmail=
.com

v4 is only this patch. I will send the other two later as a separate
series.

Thanks,
Rajan Y.

On Thu, Dec 17, 2026 at 9:06=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Tue, Dec 15, 2026 at 08:27:05AM -0600, Rajan Yadav wrote:
> > > Should the Fixes tag reference 744543c599c4 ("usb: musb: sunxi: Add s=
upport
> > > for the Allwinner sunxi musb controller") instead?
> >
> > The unbind crash is a regression from 498dbd9aea20. From 6ed05c68cbca
> > (v4.14) until 498dbd9aea20, sunxi_musb_exit() released the PHY
> > reference, so unbinding the glue did not hit this use-after-free.
> > 498dbd9aea20 removed that, and a bisect lands on it.
> >
> > You are right that the probe error path is older: it has had the wrong
> > order since 744543c599c4. If there is a v4, I will add a second Fixes
> > tag for it. The maintained stable trees have both commits, so they get
> > the patch either way.
> >
> > > Can the usb_phy field now be removed from struct sunxi_glue?
> >
> > Yes, it is only used in probe now. I kept it so this stable fix stays
> > small, like the mediatek fix 9e849380e3f8, which also kept its field.
> > It can be removed in a later cleanup.
>
> Fix it up properly please.
