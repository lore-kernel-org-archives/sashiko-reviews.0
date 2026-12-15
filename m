Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345060;
	b=dEeNBgCbXUfcSQK88XqC5UeM7eF/vrdt6q5mQu1K5ypD6iMiEGM5oIoAjxiEGuSKG+9k
	 YR8BZqzfkZI57WIV2cyVDlXYa8Q27jHhgRK6RhRjgcrH7piO3KRU0/Fdg9YGC88BxDnVw
	 E3lpL3mP+KtFKpRj7Pvi45SwoZXaImTff9yeydit+NaVh6ynrJwl9ycwmikLEkdIWxayb
	 DYFF0E8l5LSdvlcqnQEVtkLfzvrk/wb14KkwflbD4ikkstyNI7Ks0fs3ct4gm0m0OqnHh
	 MofSR4XcoiXhqNoY9H1/AjHxkWaw2uK62HOHp8JSKEg4hDzWm5upOZfnwJkKwjYiRMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ysIryp+uLrmpOK3QiyL8pmwMxKUW8VZIXmZSLKIjciI=;
	b=vt7eGvL7qCyMWvQZ36JB1Kz1tXkzmXcQoAsLQvgxvt39aQdh3DZ7u4+5xQSZZ28nvJ+w
	 o+bFtZsKog3Y6GiexkROlmOuAW8LygV9zePm76lG9HutK3Q4EZvGfwdyURXCFRXIBiLWO
	 o8URRWyUdJFeeAW4BzmHPRHm9aoVCA3cnkObOZS1Lb/KZRkopRIj9RvfDnHTJE0Rc6rKG
	 SpgYCvliEBVB6KYSAUv0eGYtp45wKcXtwNyB7NOITvJubNoO/VtyDj0sITSuou9O6RkV4
	 TavoXy3DNXqT/zhkJhkMgPkG/50NOxuM4HAwjnO1nH1Ob3bRWHM7xNJ4POpBUDyt/AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9d+VOni;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B996606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B996606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9d+VOni
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b5981c4834so8380357b3.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:30:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797345059; cv=none;
        d=google.com; s=arc-20260327;
        b=Z3EmmkIt/vywlhzXRDDT24pVnq/KiOuKClXoJFLS7RUQe4iJqpMDVkXefNilvo4Tjr
         blEyfAzrYSN2mUQAQ05Zq253ykyTGgFTpXw2EqWqSnF89ZyjOYDBwzbwpPqVKAndooyN
         3WNKAsnUq0blmupG6KD1NdPDta7oepwQBSVuCH0UWvHqSnyfq0Bzc2AphxAAzUohpNu8
         RhzPQYSRkmC14z2JGD/pvC4gS6vWojpz09kbXJQOmBcusiVumHDpdbuxM6y3IjQrZ707
         dgbqdZbxlaYlFSh/ABEp8OD62/jklIHW7MMexdLb55XPaYj00r0EJtupXYE/98pFhjUs
         9NTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ysIryp+uLrmpOK3QiyL8pmwMxKUW8VZIXmZSLKIjciI=;
        fh=Ly3aJG2LNnBX2DZ3HKkzH3naRE9hlWkB0INiQusanZ8=;
        b=YAYowIDL/lcAS4dSJBnZew0HTtkBOPhy48xKhYhp3tSOjQOmQvQZFT/ufOV2ltv1JJ
         fpbuEv9sIUP4hRkAA495TB3nWr7n0ALmpzTO8vZ7FeSwtCjBDJvbgk1NIdv2M9+hEwD0
         vFqZFgK9/TbenwxDPVsC5FW4Q8I42uXGq3JIqHWwz988Rv8b32g2Nt0sNfEq/r980NKw
         ojGzMIji4F7Fp/U4+DfqctDQ5ByHcbwnwasWwmHhJraibAJIq/pz/Ua37G3Wmr3LJBKg
         sbP/LJ3HUdAxeHMYw8dLkpZYYyf4pPGC4svWJe+NArZYNoYWXtBdowG4sdZg8Bfnh/a6
         F/rg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797345059; x=1797949859; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ysIryp+uLrmpOK3QiyL8pmwMxKUW8VZIXmZSLKIjciI=;
        b=U9d+VOni2ZtA4Ha4X82WNdeJ9YN4LkKq2dCrBQv4tGoHWsQ4VSWyDgLVHjvEB9wMWZ
         wTVx5WlBnNHmHQ5PXA4b4FjCej3eADA8ZHUztp916NJquoyfVeZQpmKdic+P1zlS8e5+
         sUR+tSZScIRu1+VmCKOws3kVd8Yk2ey0acQYII8jVKPrLZSoSkjlNDULKFeyCq3i4N5v
         nOyCQWem4Mj3rou95wt+aKoRggDTooLoVu4UZDWDAO7JAVPRLjdo8KdEvFxRUQpGKZiL
         TTBHVajfQqekcjsURuUaXn+WCSu0NXlmtwARUAifdftM1QppHVxCXc3vmjQ7CndaHIsO
         axRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345059; x=1797949859;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ysIryp+uLrmpOK3QiyL8pmwMxKUW8VZIXmZSLKIjciI=;
        b=KwoCN6sm1+UodCFlrOCfm3pHhuWaLFokegvjYYTGdSp7wiz/YnImLyMpMdrq8U/06e
         CQiQginzD7jATYjemfZ3P3P1aa6mLCSPV69Bhu+v8D4oi3W3ZFiBOLd1ThPJ8gT9wNCr
         /Wi5ZpZzwctrxn3XsYMOgGWB4+xgdM90ZWf70nPD8eQS8PzAQIP/uTsi0wHavUyJLis3
         IanQIZsWr5C934fgIHSBDIQ/4FAFai32SNmHdQdXpdp2mC3+ljI/bVUyabGT8M1Ue5qA
         JlGRURxgPGyf/zNm6XmyQtlDRH7plIRACsgqxKtRSohgOGMBUSuWaTusDo98M8pw0tf7
         vjcQ==
X-Gm-Message-State: AB4q+uEsuQsedz/LPpDiSgxnXKK5sxvHzPqGeo3o+9vsO7HqsEO+qQRJ
	vijq+fQCrv3xD4Qjyu/8oaGJsw5D86xt8xxcx4YW/tfs+MQFMTz2NosVvfLA8WDXRlVz+yd1sYn
	IU0Fbd+8T/KVeY7cXbzt3YlFkJlrH3xol1nQdiQ==
X-Gm-Gg: AZFdTZf2BUbE/WK2FbJtBpcz6cAEeSZPEhQMgiVq0NhDsIKsbX+tQOv4HOODVC5IDn5
	1SP2lV7TgfVprvq/Gv1bDondrkKIgRrZaxJvSwQSS6DtZCPlvx5fXSVR+fCsiite9lIhiH0Malh
	Jr5IUHauPxapvnDB2B/iASFHF12fXsHv9baNekesG2v/Vug8wtXnS9DRUW+idYQZc8EGEqqDSKy
	yEcgqdVh1BDHF7IdtjB59iXDY3e/edmvjYUUKEAMHx68mmAEO6Uq7szDDLFRyW5/NyDNcnX4lra
	ullNA9lEyJV7Uczc1C3Ou2Sw5sJePuGpcvSMRlo4+yfpCTCF9cl1oRAa34eQsJNtkWCxD8hVULf
	Unj1fjes1/bIYM0yzCfHo4LMxN+flchtwVz7lnzHEI8iIL51F1ANUGoF2XjR6EKByt/wYZFiSfq
	fHFPrgtHaYl5KktTykO3hKkSNQ5OFtPXo9+O83
X-Received: by 2002:a05:690e:4785:20b0:67d:a4e2:eccd with SMTP id
 956f58d0204a3-68067e47beemr2716333d50.101.1797345058879; Tue, 15 Dec 2026
 06:30:58 -0800 (PST)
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
 <20261215-musb-sunxi-unbind-v3-3-b3c338e97f5f@gmail.com> <sashiko-outbox-270115@kernel.org>
In-Reply-To: <sashiko-outbox-270115@kernel.org>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Tue, 15 Dec 2026 08:30:47 -0600
X-Gm-Features: Aa3M54oG5-tmSfxidTGByEXqVc9pGCwc3lMTDoyZZvDykak-vfaG4LRwvYDC8Qk
Message-ID: <CANxy8yRuC+B9ZxQ_H0RQYUGDAsudnEiZRAAtOt3JL0-jYrRs0w@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] usb: musb: sunxi: Unregister the extcon notifier
 in sunxi_musb_exit()
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"

> Can rebinding musb-hdrc leave glue->flags stale and out of sync with
> EXTCON_USB_HOST?

Yes. glue->flags have not been reset on child unbind since the driver
was added (744543c599c4), and a rebind gets no fresh cable state. In
current kernels this cannot be hit, because binding the child again
fails with -EEXIST. Patch 3 makes the rebind work, so it can be hit if
the cable changes while the child is unbound.

This series fixes the crash, the failed rebind and the PHY power count
(patch 2). I would like to keep it small for stable and send the state
sync as a separate patch: clear the per-bind flags in exit() and on the
init error path, and read the host state with extcon_get_state() after
registering the notifier.

Tested on the K5C with v7.4-rc7: child rebind in host mode, OTG with
Gadget Zero, and a test DT that shares PHY 0 with EHCI0/OHCI0. Not
tested: a cable change while the child is unbound (the K5C has no ID
pin), or a real board that shares PHY 0.


Thanks,
Rajan Y.
