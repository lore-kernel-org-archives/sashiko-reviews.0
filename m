Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374452;
	b=P+H1A2fQlP3WBP//LoKROB1cVXIz+XUs1li+L0t4aoE7RFCy4Vcc1j04MR7yOFF3QrGR
	 FoXDK2BTh0VdUBtI00qUfuLXWHn5yYsPDv74ULbApgd0ypmXxBlFWO86z7ljlj1Xj0S+0
	 5CjIkUoKKh2HS26rqn9W/lhHACPWMBbwQhdLC92vwa9X+bdNfoyTCryjUkdGfPzGxYypl
	 d0W3OrkLU4uOsitaTuZnP/gota4kXbd/aGTjnKf+6ptqfoE+iCDnpIT6lZx/Z2GLxdAkX
	 P+aLY2SyB+LVdv50h9Zp1q3tGk4VlHXUT40y9GLsOGS0lOG50Cf3RNC9XUa5FTtbgcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3ZPUCN5R68ZwXvP4UxgIyJw6vnYcLmuYya1xzq81XvY=;
	b=P6LqDgNaAGkbcQxpqn8ZlhlcTZc5WpFqqPkdl/wU+0aSuVJDoog5RQQfO6eK1WSdB4iA
	 sDcwE+lXo1tvU04JdYyXMoBh0Ux46swrqqqI9CvGzKPu3lUHyiwxRqzPeIYRIMb9LJrIR
	 9rkiRyCqkrFti3NZINSYawt2LKFs8wErMSsXmVAwUtyLxR5yYMJY949zuTo6rG6RCWnz8
	 NF8eNx8qKUiG4lm8VNwEQQqy14KFg1TotF5VvIjLX9hqFBQQg3FmEPtDq+ZVFXXkZN+an
	 DbJXdiEdyuDZurGwSp8Pxx8XhcyNBBBbgu3pVHDOeakj0fwBBVdSlHXCBO9gxwDdVeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rTS7QT/R";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B081606A68F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B081606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTS7QT/R
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so2097425e9.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374451; x=1797979251; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ZPUCN5R68ZwXvP4UxgIyJw6vnYcLmuYya1xzq81XvY=;
        b=rTS7QT/RPMRTZQeYfKZ2bSf89xFDQ9LZ0IgfA3oUrvkrSEsLR1O4RTi7T6fX1OqtpC
         BgwECh8yvcPZor34ImK70NB4PeKVQPUhbgwKdkrLy6AA7zlj4xJ3QUjebgXncQPGxi5u
         W/VyzmEZHXZeICPMq+V2w8m97rU9vYiePalTruymgNIMcD21lSkf2fSpGdG+OEuYF3kY
         djEKdX1ys8QwPHO6smBGAlaJyT93PHyA+y57T+wDqrRfS92bztAtXLPs1rteYNRqiPQV
         CsBDaFxfSj3Xs0Z2JuCWrzF4E6lxTLD05vCa6t9inOEGvspfQUN0xuUHQpuiytgxkqhO
         z8bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374451; x=1797979251;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ZPUCN5R68ZwXvP4UxgIyJw6vnYcLmuYya1xzq81XvY=;
        b=idTVSbNY2FquuIEG5dhi1QuaVY8k+5kZgA2IumeFnNmrT7+HZ9xVwhvL9wuG78oLHc
         zU4SIw9Hr0uCad9HXdZed3giyzFu/pITe2mSuyjTWrijH/w6NtTpD+3NnL8PwwKnHevn
         RaGwtYW5A36VQaA7H37jdbjrDw+M4xIAbfb9wpGc9NFTXYzmemXzlCpFtOEVjlDu1Ttc
         mdTp1E4QXVaYsweMSP/FfIkUVLATjo6588MKKrHrZ5uVPxNlUx9NFWJD/yKUFmKaocrr
         wEMeT/CzKlgF5pcCf2qqZ2JPYuikzsNowYgmfDHc+dbUhP9k3/gTLHtrYfs5pRwdUEyr
         l5dA==
X-Gm-Message-State: AB4q+uHNkPQjLVAH/1R2udl8LfoYp27uk+sgiQMcehQDOGa2/f5YM4Hj
	5cnUffD3r4vA9kiHq5ys0LpltIF0bNPEsiRQPB0aXvyZQiG4eUTFkn5X31Y6kzfg
X-Gm-Gg: AZFdTZcdwR7TNydFRu/HUeMr+8bgaBKO41EwEEQykY0zGXzzvcVIAnPin6YlaRQwl4i
	VWkVxis30zpOyIJX+Fc23v6Ub6ralZvbUxJnKFAyJ869hPoKj69Ba5KNc3G8g4hFFsajv+g6TZc
	ZMI7Gto5Td8MAn5nZU7brHscPBkAQxN9Ft9IHrcIVfFpHRw3xwbQmq8w1JkwHchgYyIo9UIyeQg
	uH+yDX5sJ6EmUJlexyeOGjTHknp0AhNab8XtPTGxZ3xo7knILN7aIbGn1FXCqOxsL9+ixFP+bAB
	RpHhw6ionNmJXwc6853HJlphdpINVZF+7c2RKIudS6N5sAcmB3XCxnyHvPorffoIWuUpPUVC4EK
	JMrgqvmyrZQ48HovIICD3BzwDGwe53tLnD8CjqGL8MaZD4thhlEpZ0QoQkVv03TgQalEiSKBxZ/
	3sBniBIZwH2bfj9nOPU5smKaErY0uP2oIwLuXJ71knRiqEvBs+fCRDsZ51BQgySuYf8vvLXtIdr
	LfjlhNdfpnbbj3YxIW/aJLLSktMXMH4mWXX3Gf44FC70GeS9h88580lwwM74UNV9GGogUbH3khT
	S+fvvFQGhV8/UfMXlxVvbA5HogI=
X-Received: by 2002:a05:600c:64c7:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bd92e5213fmr13779415e9.34.1797374450732;
        Tue, 15 Dec 2026 14:40:50 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aae6sm1426451f8f.5.2026.12.15.14.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:50 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 25/25] wifi: brcmax: add Kconfig, Makefile and MAINTAINERS entry
Date: Tue, 15 Dec 2026 23:40:46 +0100
Message-ID: <20261215224046.182871-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266744@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-26-wafgo01@gmail.com> <sashiko-outbox-266744@kernel.org>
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

Thanks, both fixed in v2:

- BRCMAX depends on BCMA and BCMA_HOST_SOC, like BGMAC_BCMA.
- brcmax_tone_load() keeps the phase in an s32 (max 92160), no 64 bit
  modulo.

The driver v2 comes as its own RFC series; PMB and bcma go separate.

Wadim
