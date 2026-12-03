Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312368;
	b=hocX6Ra7kFidwMLOzWzwD3dtPYXtu0OpdzjdNtJFT0Ul/q2KOHDo2ZaUZ3sS2TAzC0Cn
	 EIVMXvPFcHPv+HtJTywZ11GIqmG56olCrqZx/5yy8aNssrxDf0JkKeBqQ8s33Rj50R9Q3
	 6PWF7/ilwBtNEo1P0FI7czTUfm8ogNfTmnrMciHPXZFfv8k8WCZOgK3naKI0Jt1fNXmQi
	 100QAn3GxSBBK+V8OSJnrO+a/HCOYgUk+cZkkUEw8kzjMtJqxCiXHknomeJZr/zwtf37y
	 VmcQT/ZMOmNi48hbuJ7lYV/+Hy5MIIpCK/BqFohV8qhGrmh5p5q6B6azSQ8LJIy2Cdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/FgE46QN9CCuDdnzGPRoBS1w6WNjHA6xX0/9BuKmxlM=;
	b=T7Yyl44yaBPWTJKrAI/H9ov94qSWnOymListIABI10bMNQ4v4RgcSggZtityl0rBrgJl
	 ZQSMv7izbkKYk4G1NoOTR0nsLRn+v1TDjP6VpYhJgcaxJlw/E/y88Wr+4OK0HwYV+a28C
	 S1T+EziZz6ldu3zHgRML5fDCHsElwSvjOjz3E3cJhHN4HbUSpcUEzNhDJFrHVqoAq3ilz
	 zsf2qmuZKSu+XALWdZdWyoVfCSZJPUqyzkhVUmgSbuiuh9sTzSIsvR4+KKelDOiCGmKk2
	 kBPhg1Z3IadW94UcHzYe4CC9b6jkDi6lOc3o98ocrWERCB1JMr/yk+5e5qHfMzAmNrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBRns94i;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24923606A322
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 15:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24923606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eBRns94i
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so10561037eec.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 07:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796312367; x=1796917167; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/FgE46QN9CCuDdnzGPRoBS1w6WNjHA6xX0/9BuKmxlM=;
        b=eBRns94iUWT7cG/aqbBVBmnZYTHSAB3xYKKiiz4BQFUL064Gk2avj7dPnQekTJU14n
         hkTWp+yzKfnAYnQ2btp88A9X6KHH0OlB8aOgZZxRCT48VMX5dJ6ZAzp+8wnmg03UB/rr
         MCMr92HlwbXxmnZsPcjm97vbn0/JS2KVg4i7C5vuxfGfkaMD3eDLssIxdsne617g6eWr
         QpsytmcOg3xA26uyOtr1tX0xtzrq9jh+eNmXppmk2OsBNzxmw1+rHJIIg0ml+lBJSDZ2
         IMtkV5YKJ1W8RjrXSjxvVsH/xcQ/fox4VjqGQd0pV5NOs1iY1Rc6WbuOEe1wPkcgALAH
         i26Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312367; x=1796917167;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/FgE46QN9CCuDdnzGPRoBS1w6WNjHA6xX0/9BuKmxlM=;
        b=aXudjA2A6Ly1yMrnJixDIV+55QbN+R2e51T8P8mSFbAcVu6cJTKLUNYJGjvTB/xCR6
         eRZML73xgdvc6+cWLoEBlWFRlXIRTt8nV9Rs5zICenxI1eEVLBdqNZBpgkOilCWrhAGo
         HKEL4ML58xxsSpQeh95sSDAF/YbxggPGiQdyxph4Lc0nSGu9RyK+vxVJ4M3PzTuMKZu2
         yxAkcouBF9Qa+Ujll5d5weyCZzZnAgRtLII4VTVmu/Oqf8L1PDnNR6NVmxjVunVXVZCD
         yL97ldHImWcfPTRj2YhyErrqZgKOjnPwSLNtMgKEz6J5wR3t2cyE497WQQl0ENh035w8
         Ewrw==
X-Gm-Message-State: APuU4Z90kSER/Te/ZT0XliB3PkoVZFm7xgE1wQU5k1/fLqQreuU8ea/+
	lnxLNBqx3OKUNIJhL8tILvT9pptCQZCJXHeGn0al52hdpSls8KTmISoE/11IkU3o
X-Gm-Gg: AZFdTZd155MRJ//KY3UoEzBNswc0XsiS05B91XiKTj9mTOvwLFyln32lrMl7rrvoP+C
	Qa24WJfSX+4SA2iGI7rPkHr1TD/lmy+Z5+qAzXLox1VB+hLaunBieL5/wY9bPbkmPhFC3qoy2rK
	WEUGHwZTUrFxYkSfsjNyXN7DkAgmpIcRzKyJ1Py6AbCWlkCAHpbtDgwGmzuraE48lQm4sVqu9rH
	1FImKY3TPhVthao1pMD7zelHTTc/gpHglIUwFSNqai6kFeCvwcTcbeEbh9dRKjp77Gqj19LPgDg
	cQ6/7w8znp/ps6UtggI5SghsMeLvUaSwm/pRI0mr4VNXTTHi5YDJSLRp0rcLOtYp1t/WP/HUOSi
	6EBWNeiJxxzS/OT+iz8uYATR074uJ6UCml3Knoh1ElpiGnrk8xJt9fZm/5cQHkGh0QtqvYdjmAj
	W6puUB80OTnL4aLZSfGt0ms0uaYgQKYdGQUMO7619Z1JywZgiTrQ17piViQU8rNFfnJebvJeKEV
	5iY+ghFf3yawjpu6IADYEYQo5SkkgoVFjfd4tyLNEpXYXT6KOwAZ1OG6UDu9lMC3IGnKQoLWZhD
	A8R06qCrqT4gJT0rTjfJuT1UIUDY0Gulqb9oV8eabUr3CytfauPHP/m3ng==
X-Received: by 2002:a05:7301:e2f:b0:387:48df:e851 with SMTP id 5a478bee46e88-38748dfe917mr1050267eec.36.1796312367196;
        Thu, 03 Dec 2026 07:39:27 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:9548:cb42:810d:3937:188:4f69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm89900888eec.0.2026.12.03.07.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:39:26 -0800 (PST)
From: joonhoekim <26rote@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Joonhoe Kim <26rote@gmail.com>,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	conor+dt@kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: kaanapali: Set the peripheral ID of the DCC TPDM
Date: Fri,  4 Dec 2026 00:39:23 +0900
Message-ID: <20261203153923.157-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <sashiko-outbox-248083@kernel.org>
References: <20261203145953.1889-1-26rote@gmail.com> <20261203145953.1889-3-26rote@gmail.com> <sashiko-outbox-248083@kernel.org>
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

From: Joonhoe Kim <26rote@gmail.com>

On Thu, Dec 03, 2026 at 03:13:06PM +0000, sashiko-bot@kernel.org wrote:
> Should this node use status = "disabled" (or status = "fail") instead of
> a non-matching arm,primecell-periphid?

Yes. The TPDM driver's ID was narrowed to 0x001f0e00 to keep components
with ID 0x000f0e00 from matching it, so reusing that ID here is wrong.
shikra.dtsi already marks its DCC TPDM status = "fail"; v2 will do the
same and drop the binding patch.
