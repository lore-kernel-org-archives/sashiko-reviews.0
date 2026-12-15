Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374419;
	b=00d02/xMQoC8/J/frav3gRNKBUdz8CdwFnCKA8MonQ3xRDnjn54MrWJc0gU0+oqlXkwu
	 cH/D2B2GdnCWBhNFCtfazfEOuvL1qxkBQLmcQWrG0p6Z/MqHX+565tmjIxtJtcG02nWLK
	 qvq65OftV1G9ZPSTyT2E4RsdWp2Vl02KqlKgKZ19+IhQK857Du7dkWTk0MxQiCWZ+COZC
	 FDJSxl2IU4qqxQudhQIdgph/1N1gSeJ14TJgN43dkkes933RkDs3VYV3SHBOpzIn/gjF4
	 WbOrg0qe2n6XijKSS40OiKSX+HbdAoaHLyRHh4ind+22zMek3v72TG6fK+ZPC3DFb3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=k3xS3+icrx8KKMTPwCUhLlLjHdc+e3sESzPMWX5GrJs=;
	b=A67SW4p0/ZDJDd5DJCi4zc+14Yglc6OWKza4hlPcR/7mPNBHLdkwSgue/X6d0HUNE95J
	 cCmnmiVMOYwlclDMR3b1ECcbqpZf7ea5BPt1Dz+pVOeJug6MYQta8sjzITzOq29fUlXqs
	 C6mde6QFbYtt1iFjnSeXMSm9hSq4Arsnq+MXLjDG05h+KOzYJ89RlVq//UEN2FaLCFHCg
	 92uZnMDGygnUpQemXC6Fd3cve27MHvg+xa/u7c/wGYha5oLZzRyPKtwTNlYDzmcxH4mmN
	 Is74ehxKIq2UuHYUsvLHLwiYBhmuLGEuOPGkPzYXGq7TcJRo1Qjo80jwsAhjc/bQnjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMcTPfX3;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7E9606A321
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC7E9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMcTPfX3
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd84544573so9709295e9.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374417; x=1797979217; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k3xS3+icrx8KKMTPwCUhLlLjHdc+e3sESzPMWX5GrJs=;
        b=NMcTPfX3mn6eMq9MHVpsxdaxjw7SF1nTxFIeyqkDXNy4srbB18uptGyoHtb4gsbD5q
         +MMtchhj/ikSldfO790NGdfxY+UCKkw1X8pAPSk/6HC8usBHjZIWSo3qT6vo4WK4Pl4+
         d+wbt6lD1KUkZawiHYeU3mDts1sTa6XjlEsBqjW1s8yYTqtmZAzC8kVv5PxYCACUTR2A
         xD3b5/r2mwEco5qiMyCSHeTyrDxBePoSX6w8o6XA4SIkkyig/J3kDc9B6Z8ajxoCHLeU
         qX367muVOGkCho9Om4TNQ85yGwgfZOFKEe8799rAlOCiNRv2E9wS5PWkrsayvwW43iHZ
         dA8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374417; x=1797979217;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k3xS3+icrx8KKMTPwCUhLlLjHdc+e3sESzPMWX5GrJs=;
        b=2t9LEY3LEE4CNmYhHfxlhAADuO2/Mv2qdPQJYyGgf7nHBbZzFdj48KCZVlH1TBzgzi
         MsdlcbK/n4uxoJdAtP0SIrmdDOsKHt7OIlTuK615OHIgpA8t+nihxfO8XFRUM9tBcpBy
         dCFLxrP7RjtAwkQigF/L7WO7OSvCXhNWK9s0CSZUm6jBCgDcnQm2SySfaFb+ZoaEbGCU
         vqb29SNXLG3EgWCoXPfoNrmL8r1pXkGk9hfxJIeFvtxP6PsgMQUqMpb/pqX8nn1+sCNd
         DSl39ur/sYaaUxJPatE3BzcQX9meQjhlJbWqH5+Klxpc2KEcyvneTM/BMSdPuHJ0+yO4
         nW/A==
X-Gm-Message-State: AB4q+uEvL39Z28J/12QBQyU4De+9a3OH/h5TfOEkiRlK9vCTpem0ksJS
	hShyYnyraafKO6b4O0I1OTK4bQvIWbrVrTlKgcRFqraWM5HrIWv7PI23MvehITiy
X-Gm-Gg: AZFdTZfvJjYnJJH547dRyMRCp6DuNWmoxC3DIpZEoT9mlHSihr1k9vPg8+9+pFsCUr1
	pBKOYg0O5HsmnXNsU6Y2WO+itt4xhd4FlOF4LwRjGGuBU+nPf+tdfS3uFBmpicqaeuVe/g6TPvG
	bv+7NHXriWw5uuVQ4A31DtGzJWVMyDYjuoloNcv6Np13+jjLBmqUHH2RE9gdldhQ4yblC7BVWrd
	sMhTSmr0AU9magp3tJrOBQSN96Ly07Yio8xpDTrP4oIcHY5+FHkzEFEZ0TyeSoJ3vtfjFG0164O
	ezbvCE2vXWu9NboWDabpaZJ8O85K8G3kiYKe68I2LjWFPSbqnHYX41MZDAgArJm1PRM6Yo+/mVr
	OWH1OY1KBIcRparN3fn+vCAtiHztwJgG0piXZfPA/6jPHbyyBFPGC6p94paLBGX7d5YtRJHsDSC
	hGiAqwu14ZCFZIxB7OycMtJ+J8q7BftcZYEgzR+gdzmqv8artH1+u6QgreqHe7ZYmiTExLlQeh2
	2WzUwohOMUmcTURVKxZpM/doHrHSsrtZECCuHExCxEAldrxyshmyApVM8HeWejfQzpQN+MlvQKC
	sthsdSfEuYWOCL82C0SCbhp1VC4=
X-Received: by 2002:a05:600c:64c7:b0:4bd:8c7e:736d with SMTP id 5b1f17b1804b1-4bd92e519b8mr13174745e9.28.1797374417137;
        Tue, 15 Dec 2026 14:40:17 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm96934595e9.15.2026.12.15.14.40.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:16 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 17/25] wifi: brcmax: add core, firmware and microcode loading
Date: Tue, 15 Dec 2026 23:40:16 +0100
Message-ID: <20261215224016.182380-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266746@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-18-wafgo01@gmail.com> <sashiko-outbox-266746@kernel.org>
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

Thanks, all fixed in v2:

- NAPI mask: the IRQ mask is built in one place under irq_lock, the
  poll unmasks only if NAPI is not scheduled again, and the GP0 path
  keeps the NAPI mask.
- stop() disables NAPI, stops the TX DMA and drops the pending statuses
  and frames, so no TX status reaches mac80211 after stop() or during
  ieee80211_unregister_hw().
- The commit message does not name the SMC download any more, it is in
  patch 18.
- MACINTSTATUS is read back after the ack in brcmax_isr(), and
  MACINTMASK after the write in brcmax_irq_off().
- brcmax_inits_check() checks addr & ~3 against 0x0, 0x4 and 0xc.

Wadim
