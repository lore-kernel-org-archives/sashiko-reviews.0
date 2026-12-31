Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737997;
	b=m/QVg8qEnLDOLwtjT00E/tXXwtnCArIX0FwUCdW8himYpk610qynkyjHMQHk637OGmm3
	 DnUXf2Uv7uS1WMIuHH90bcPK1ggIovpcX+944TKQLAk0CKRvuShIF9+5TP082pRIfE55b
	 MahisTqpv1L42s+YK7HH1EgzsqkAnawGi6uj0zwvlBa2A9LGsXzRBihigh6qQiQxldeY2
	 EI1ybcNT67bnHesM8nWYc2zlD47clJrpc9Y9BljWZW967RM9sEx7QeC6OrhUJlMv5Yjqx
	 9LDWepwJW3Li4lky+mDRy/Vmq7lSU2ks/3GK9LFKEevDYDL2pl4a3OhWVEpf+kYPmMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fjPprOKdTVbLAxT7AGuPu4OKsTKJw5Ra4KLnqx5QKPc=;
	b=Tpm0bCzS8+/6hcDSYae9hXkf79XWUG98S2FKTMNy0ZHpbfBj8OknkU7TMaCWqu1vg+Ji
	 6dP9qztARorxLgJSUf/tjjPgHBeTLa+df2PmyjvsHZMzI9XQnlkK6v12cs1nG36TMvPbE
	 6TMkSWs7ILf+7jMO8dtKYru2qCTjZ0mgQ4/+2U26qF0FG7J15qMe9qA/IawkYySf2tH0y
	 KGsk9HSrtOwOXQb3w5cUguNROg0SFmdfFrtUQX8cfs2l6NIVSfxR/NMOA2+7+ohSi45BX
	 eucIQYiYs681LfSCPDuNp+MnlqBNeMgViNcUzyKS+p+KLRrb10PFsRnYaQAhCYm0p7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GKV/j371";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5237C606A683
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 17:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5237C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKV/j371
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff4ed9feaso942153f8f.2
        for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 09:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798737996; x=1799342796; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fjPprOKdTVbLAxT7AGuPu4OKsTKJw5Ra4KLnqx5QKPc=;
        b=GKV/j371BBcX7YDvUj4DOSoLxcMemLPmqN7x7jxB+5Bn7mT0A5mE45BgAyCB1w41Bc
         697JRG117ihrRyV1rTpfElW40g03JHlqi+rSzhq8BSN4AlQr37bd63103/bQ1/nAOJ0x
         U9CgnYN+yvxXgnw4w5yH0fJWf0Gq6FKmlZkY86JXbooPP7JeS0qFdVUvPky9pkWCK2i5
         woB3uyvC/aGtN1OhWkn/KmUysdUKf9jKnbty2ouzL4BU5kYyqekt5ZqkEm/SDYeU+EbB
         8+eOCftgj6luG/mMegoDXGGH9i8pFAfN5vcrJBn2h7eItJpJSl7Twy3oFYO30FyK6dPt
         MHOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798737996; x=1799342796;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fjPprOKdTVbLAxT7AGuPu4OKsTKJw5Ra4KLnqx5QKPc=;
        b=SDjYyAUf4A5hYhDgB0LHEDwB2s5vBKbd3F85Fb0cSeFbxYmnf7D931RmwT78bU2U0R
         isyp3PfRjI7IKrm+9XBvSL6+zLWOXd60yWmixOQYuEJ5/jycYCWUHazZawLAfjqzmxad
         5x0CfarLwYTXxeJwFVvqYlvPEKJxsOE/6sjXntKLanuKg2nZ3UZdak2xlCAoH3TvOKFl
         XXGNjKzTbVRkyIUr320sZP3e913gICmh8qhC1vyZ5jk+ggBzX+rCW3mc+tpaGfKGRG36
         zA6tiKILbvfGCjJh2MR8ySuYVgHqBPmem+7v65JM979nNAMk4hTnMDQ96/eWAxRHfwrs
         TxUQ==
X-Gm-Message-State: AB4q+uEFrS1RCFCXQLXhL2ozo9znWFNrWcXunkVO4nQKp+zjY6MsT+pu
	E0OddbjnByJylicuhDKAO7oNA9XUmaPo9ICyy/JT0AK9sDTtYv/8UNRRjI+FqtUVYY1dMw==
X-Gm-Gg: AZFdTZea+wLnrzOFa3DwiLRg/h+BQ3gQZXyY56nQWHPw7pOasIE1waONnCEX5mHHaTA
	gGCJDWOG2e+zZsL6oi06aTsiLqhSZFmq7bp/OgJhfLgmx7OJ5bpYEvbH3gAPS/Oz/sVVnHjpxnx
	zkf0D66gl6t3bqfwdlKV6ojFTD8svVZxGJojsaNOvPkZPM/Dq5TXlFA8r2vYha6FnpeQePD4fJB
	dM8kt8Tveu/iB6ZOQPML5i1G4oImWUDC1mR9hhFRTJX5DpcSFP+aYSCI9PXoCGpHkBajl1hPmPv
	Esu+vKGzimP4zY9wbwpGtAJiViFocP7v15BkXCIG7Y9y6P8d3LeXahLx5tutUgPy0kSWkec6IjE
	zKW/JllmcQWZSk804kmWtyXUC0ZR9n8ny0eCloZ88TPXFOo+insW9TmUnKKw6MHTPobNGmFpnBq
	ZcWlgkgk0BO0t0So1jGvJ0zbIX54ajGr8qvrDbkEP2jEYjLpz8EtjBg4TDJ9rMPsnbLzCGH4k82
	OfqgD5qiGvBnsoIA3gjDXqrdYMgbaxJJFRJAj1ZCsdvRykzmFbOlUJkAJAcCku3O+Ph956em73a
	WxVqE2u7F/m7415K9rtpUzrqlwdWEBlo/VbaoepXzAjsZJ789IFlf0Cw4fG2znpJWcZmLYE7GhL
	27GmaAZXU7jvRkmMuSLwHASd077b4bdhqrV8zSjUjzF/Xzs1iH1A=
X-Received: by 2002:a05:600c:e558:10b0:4bd:d38b:41f3 with SMTP id 5b1f17b1804b1-4bdd38b4648mr287099545e9.0.1798737995602;
        Thu, 31 Dec 2026 09:26:35 -0800 (PST)
Received: from aether.tail04ad90.ts.net ([5.176.99.166])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm978389075e9.7.2026.12.31.09.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:26:35 -0800 (PST)
From: =?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_fs: fix use-after-free of the gadget in ffs_closed()
Date: Thu, 31 Dec 2026 20:25:54 +0300
Message-ID: <20261231172628.1718157-1-yigitturan29@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-294105@kernel.org>
References: <sashiko-outbox-294105@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When a concurrent rmdir removes the function, configfs_rmdir() ->
> unlink_group() -> unlink_obj() in fs/configfs/dir.c clears
> item->ci_parent with a plain assignment ("item->ci_parent = NULL")
> under subsys->su_mutex. Without a matching WRITE_ONCE() in
> unlink_obj(), this triggers a KCSAN data race and does not prevent
> store tearing on the write side.

This was left untouched intentionally to keep this Cc: stable fix
scoped to drivers/usb/gadget/function/ without pulling fs/configfs/
changes into the same patch.

If maintainers prefer to address the unmarked store for
CONFIG_KCSAN_STRICT=y as well, I am happy to send a v3 as a 2-patch
series adding WRITE_ONCE() in fs/configfs/dir.c first.

Thanks,
Yiğit
