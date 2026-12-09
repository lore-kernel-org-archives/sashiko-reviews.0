Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813394;
	b=zdSyd76bSE6M9yugQjDEMkm58DHcXlc6RoO215wLEJpjMpCIO+tC2jxtsSkPYFxgfFmk
	 VMOz0V9GSG1snhFznx2AhhgJVZzGxQ2JGpqsNWEm1gv6bIaQKQkEX/L/KWOqSC9sZKW8w
	 bLzAf7NORWoJi7NroETdfiIyb64prHNPm4MMrMRViVfpwGkMZf2MscURurgPqCkoGaOal
	 mFPL7fhUf1syNkHRXzimKBT3Dba0yDMlJEQiNeS0fDoeQHbIKHHSk6inoAys88kC6/ArV
	 nbJQ+DJ4p7MSRWkBHsVoUuczcAoylytImZ4dkazodeoT9YTBoFRumy3k/4kdZqUDb+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813394;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=n60zhPMY3I1kCWKVu+PTHXs4qiQT0c9VZXRiS06ih1c=;
	b=bzCkXD8FF1ABhxysUUQGxydRx2JwDCPvnch2RaCk9CcZGDIgvi4HutABQ/ivBPbik4v5
	 wNruHz0M+JhJGUenwnMq5QZkz51ImuTz0HhKoTfrUb2ylt/lACSV5Aqj0E7Qoo/zDQ7YD
	 Bbi5Qs6yeNuZ+RMs0OfH973Csc4dmbuymAvAlLNDDqUBA2LJaHufpuFG43aTxwaFJToll
	 AfycJ9KzGK25osGy+8PwWpb3IOCD+KCqycf9t6a6vAVm+3MoPY5157ovb2/OoZw5dq4Sx
	 nldKYVIIEbCJUVQUEoID8Akq45kPvMkH8GK/bQoBbweM4UOv57jmDjyGNuojRcc7Ggw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=MPSsnv1k;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F041E606A334
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 10:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F041E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=MPSsnv1k
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jkszb6xybz5B7RS;
	Wed, 09 Dec 2026 18:49:47 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796813388;
	bh=p0NqjsAPExeUFnqF98y3KUqV/h3zez0CQmFR56wZn4c=;
	h=In-Reply-To:References:Date:From:To:Subject;
	b=MPSsnv1kw8DOv0BqeWm1cRU8wckQSv2OBu+B4rURQIFij+HlkVdywypRuTmO5ksym
	 l1rix9gm45xI83U+jYjoPgpPdzQ4Q+zFU30LDXCbaNEwUJNhTJRZWkcXdWFT4B7/JA
	 Dqwse4hlCmK3J2yeNk6Yu68FPh6v8mu8xrrTok/zqlCcjNjtWjxF1iTvwzEajnQUaI
	 E/CfglzXXH1mzZSLphOKjMBiqdP+Sokx8+uE9zAwXz8BmD2Q3q+GCD+sM3SdOI6BP3
	 w+6iZfwBcb31Pplmk7tsIJcAnK3LCS0V1D7yTYP32ABM5/GuUkLHN5Jpc4BGdZHeu0
	 jsx/Rvvm1Ciqg==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6B9AniGi019746;
	Wed, 9 Dec 2026 18:49:44 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 9 Dec 2026 18:49:46 +0800 (CST)
X-Zmail-TransId: 2afc6b19324a066-bd6c0
X-Mailer: Zmail v1.0
Message-ID: <20261209184946831XtQl-4q12LWP2Hkv2fS-H@zte.com.cn>
In-Reply-To: <sashiko-outbox-258525@kernel.org>
References: 20261209182622332_Wn2AQ2xdI76otVWY4ieY@zte.com.cn,20261209182623878bdgDtznfPAdyJ8C2MUHQt@zte.com.cn,sashiko-outbox-258525@kernel.org
Date: Wed, 9 Dec 2026 18:49:46 +0800 (CST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <sashiko-reviews@lists.linux.dev>, <linux-nvme@lists.infradead.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCAxLzJdIG52bWV0OiByZWplY3QgYSBzaG9ydCBQUiBsb2cgcGFnZSByZWFkIHdpdGhvdXQgY29uc3VtaW5nIHRoZSBlbnRyeQ==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B9AniGi019746
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 09 Dec 2026 18:49:48 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B19324B.000/4jkszb6xybz5B7RS

> Can this reuse nvmet_check_data_len_lte(req, sizeof(log)) instead of
> open-coding the length check?
>
> Should this check run before nvmet_zero_sgl(req, 0,
> req->transfer_len)?

Both are valid.  I'll use nvmet_check_data_len_lte(req, sizeof(log))
before nvmet_zero_sgl() in v2.

Thanks,
Shao
