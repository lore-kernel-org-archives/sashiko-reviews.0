Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374382;
	b=nuP5zA3OXLnIWcq0KEwCiUgiXum6QiZsI5bkPKCD8I+mk/O7dtBfSbtoaZuO+lV9uQx1
	 NXyV9+cs2WwTicCwbXdUGK1L6pg7T3g0mgFMwEOp8nRQkLBs4QXXEb+YVW/VB8ou4OsDq
	 4LUVeNUxtM458DMHyUY0RAu0OMLg5qRNwij6yBGT71amyc8S+yRY8a0+/i9N/gvF4lpjd
	 TVw7AvMogobRqZzirWqCZb/08EDPOsJwpT52RDeXx+0wOOydrXL2oc9aE7ltbpJLv4miM
	 5kLrW+ZS6uFn20cy8a+xbC37pQq4oELmwSzVLd7OBXUl/gUxwNP3WKRljTbRSKorY2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2yBNXBJcEKy1r9j0xgJSLERrb9b5vtyxoGcGCvzeR9E=;
	b=OuQgbt3YBd4X4ZzzpMVBvuPFi5m+dPDJZDuTAZ86fIgbnFWBE8GLpOtdSHKVCa9pOSWy
	 0sxxJSBfwAaNZZLGA1JIzASsqqqe7mwWD+VMtsjLWph5L10/I4fadBIEbo/EnVTKPoAtS
	 3NE2fbn7ogiTIO3p/QDCkLS7zRMIkE3eXHXCuyctSRu+svXhX/opRI7B0pFAvydyMu75L
	 fM9tQ4vYF+BiWxljAz63I0/rcjcD/uYMn7Z9KawHjHggKOleK6ReNG2+gyfqsi1JG0qdS
	 GkRSgASU85KFOoe7qJ6sOzZwkes5hE0oNCLDyC16x3/fsqNzN3SqyN/c/dafO/tXRBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBVA1vwP;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB21606A334
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AB21606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBVA1vwP
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa5103so834118f8f.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374381; x=1797979181; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2yBNXBJcEKy1r9j0xgJSLERrb9b5vtyxoGcGCvzeR9E=;
        b=dBVA1vwPtg8uwbJea5Ck794ce4xxFtD3nqGI55zmZfLZiUgJYuD6j8mBJwg4IRAFT2
         kQKinZoT+IyBXr0HN2vfgZFSSq2wTEawVr1qGy7DgOeIpdl0kUbxC+QLMfHXHXAjeiFN
         5Gss0kP9ICewfWcJJNWrp/xi0okmI9lqlClKN8b3wYEJmeOboJ7SbqCi70hyo3SIwT6C
         E02wiKY7lAePe5s/m7RDPEbzFqlPJbYlMkahcZkOpQ90G6LL1vgsg5/iUylHWaz6e2Rv
         kdAcArz534LPS6dw5qJ8Wvqb3dIHx6enQXCMa4pFadRARafoLkqbgsxz6Ov7NW5bMj/j
         pydw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374381; x=1797979181;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2yBNXBJcEKy1r9j0xgJSLERrb9b5vtyxoGcGCvzeR9E=;
        b=TZFxdmmV3HIGpajj94427pbA8M1mQ7Xrrzu89a6Qwoqts74IzuGodA5naJJf19mNLc
         rQbLxdGELn4SfXzgVNysJfe9HomjgWny4tyDDRSSM5wPWHYYw7Q4e5DsAmZ/Bs0X6d+4
         fkbP6geI+ADcZmCfhW4cPUYCgjiUDHo36mzqmR3+4JD06DQycEiNb8+nSFR6OApyxy2Z
         G+IOfwKtuQQvHmc8UwLUuUgxeILKKlIRQBVcJcM8IGyXe3s5C5fbTcfcVYeExpv1awCk
         H/m2u3kbv8DMIQ7/h6tnszgZrI8j02lE26KYf1oSI5ls/KK7oWOYfkSb1YUZSKyrkdsJ
         xszA==
X-Gm-Message-State: AB4q+uFEz3OJ7lVm2e/8xMldakL2D7b27YN3AYOOA61cmI7W6lGCW/1P
	9XRYOtwfKpE8QuZSXLm9B8B9kz9SI5oL+rAYbKqEKHhdZ9SK010JcTgY6LpaWUud
X-Gm-Gg: AZFdTZcHv6VrtiCawZhufCgOA9CxKiRSrkeLPRs0fBSZup/WZwwPjHywbzYV2a9yRqb
	xoQl/Vg+roEHyXuqkn5+HtouhlwsPyHs/Gc6y/bt+XRnSFg1pg5THBCAgNmU/oLKKcOuqAGQEze
	3ADHDDrNxkJ4QZb5rCiYH7IkXb35v1A8Pn4F1cOu+bteDWwPZfuygg9EScrfvPZujnLsEO4TKYS
	b+J410hyQFCITCghi9ThS2/Ys2XHrihORZMmliJtiM0v9QLTk41LUwa7oVqU+t0j8Dl+uzzdkMt
	M6T1VfleYynZ5D4iQRBBLmpqZkGw19twNvqvcQkiPEYidfyo0VdpjFybSVoTxfI4tC7ShkXa/4r
	euX87/hIUHYUvi/d+1I+f0gRCb3rnydadbpu9bfPZBxWrzFPOlXAQZxa5hgXGPYBQ/NS4PT3lJr
	r86bsIt6EkQVKRLDb/SZJxG7W7MUo+41AJFmBb5fclQhXFfg68na45lCiUoGLCOJVv6unXH1b4V
	cIfLiklBW3surfdXnJmabmZJk/mJg61PBbVEAvSsnmAdEcgZQA32Fo3nF4CREGrRvywyRMwsXTj
	4eiHlhB1s2D9eL/zjAPRF0QnZac=
X-Received: by 2002:a05:6000:18a5:b0:4e8:cea6:2451 with SMTP id ffacd0b85a97d-4ea7c946ce8mr544986f8f.18.1797374380800;
        Tue, 15 Dec 2026 14:39:40 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm1291752f8f.11.2026.12.15.14.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:40 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 04/25] dt-bindings: bus: Convert brcm,bus-axi to DT schema
Date: Tue, 15 Dec 2026 23:39:39 +0100
Message-ID: <20261215223940.179326-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266727@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-5-wafgo01@gmail.com> <sashiko-outbox-266727@kernel.org>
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

Thanks, fixed in v2:

- The gic stub in the example has no compatible any more, so it needs
  no reg.

In v2 the binding goes together with the bcma patches as their own
series, without the driver.

Wadim
