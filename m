Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272673;
	b=anW/T4rqElO/KmxVDBGXKoQbo1i8b/Mrg2hnq4Lp8c7zXQtx9dgnGFz9Whcv23BdG5gQ
	 7rXyHK69fgXa1BB2VYIPAtYpWtQcSFkXaRGBz5GvXmaBanrTpet546J3ro+mq9QfVWWf8
	 28n09z5gjzHUjjXMpNoIVngEw5b1ABMvB/JFWMm392R4BoAKrwP95nwrIzwWQhOdA17aU
	 1rZh70NgfXf34aEaFXLdo2w+ZhAwHZOwpx88JYThrexJfDhozDGHPU1pN07seEzdTIGP3
	 499phuDMuBWS/Hc1tuCZ0J4qYiTiczZlhwmjaLp2zJiQDKckrcHKY0QpjQKMqBLcx1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=WWJNl8NeD2SukKmU2BwmfNuczpSAdtJyrb8ds2PGZnk=;
	b=uDceVMd7xT/B/yQIoTMr89ICmS9FCePTj1alP4IqJ76okZJIDXOup9vCXly9Dz2llcPd
	 +AsUvyX/sDZonAbjAk7UYuzQXf36fsh2Pmj5fgHl+Ms821vubQAVPUDBaqCuyMqdUvxmk
	 PxtiKsKRuGOiScppiFERvxRnMXFVdRNQWuefNxOuRd7iIbRTcvEcRynPu08FUw4GXXHDA
	 Co/4TwyXTZhR9fGawB0DL2Qjc2G+2GEbXHZDhHBdouLJzswBzfyXQgmH9HQ95AA7GRZ/1
	 +D3mJx2eLmnEQbkUJ2fVqRYKld7DYyH5IIPHN2BX/boqAYAc5wA2uB60g8JfoDBYDPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMf09uHP;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CC9606A321
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65CC9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMf09uHP
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce17beaecd3so1116117a12.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272673; x=1797877473; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WWJNl8NeD2SukKmU2BwmfNuczpSAdtJyrb8ds2PGZnk=;
        b=bMf09uHPofMFc/WanGs9qtNtImXW2uoCXJLpUOO++4cnFLPUfikJFRpswJEFcyYy4f
         yVjapyQ4M5oX1NlkseNXz63n0FDth6c5ImOjOn1hmJmtATWBlrRmPE71zzSO3C/r6BYY
         FF3UjbIeiU9s3dKgSXRj2WzMySca4NEogrHmrzJ25eBEH2MzEEwi5ZAmg2SqHYuitSQu
         boDm+JG1DB3K7JOzR8anOiBUBhVo+0K2jM0+dBq56lATPAVBnCcuAexs8DPb5+mGFM1K
         avp37daVAKNEWc59oGZcd3WQdRgddKc1SlccR+LG3uLx4KWgo2+xXxMXhjswcZ2X/fn9
         AQlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272673; x=1797877473;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WWJNl8NeD2SukKmU2BwmfNuczpSAdtJyrb8ds2PGZnk=;
        b=W7w4MUXDkMHpzZe615UEvqz7EjB+NdhDcowBH4b0e2FElKVePm0UrbYqbRFwWOLUd7
         TNdJoSuCaK45Mjqaecetg+Pj6ka0PmHrwmphnlS4/0HVxQLMdmv0k0zMUmEu3+6VTorz
         w4u6m5cSWaosQk8BGwWdUIhk5DZBR3P03WCMttnp9b/Buaq3MGOcmg53E4Y0Eb3qNsLp
         n8Zpp/O4dIlNYeM4TlQJkCCnGz6DuSfSSZTD+GcVcVj03uazCx3Gz2NfJWw7689rIEyJ
         sE61W8eFwLONAe4XkGHM2QIzzTy7yd94aYPAa0GuxK8G/bQ3k8hJ8W4yBsGStuFHy/OS
         G7KQ==
X-Forwarded-Encrypted: i=1; AL+hErFO7oZ1klUAh7JhwOXt65JfqCRL3Kvf6HtwQ/Bw4ZZscIz2UFaWrH8s+/O7Yjj2sn8dZ0b0A+z8oPKzYIpJhYI=@lists.linux.dev
X-Gm-Message-State: APuU4Z+FKdCprt8esPQ7JJrPe0EblNN24PDMq3y7OVkK0GkjRUgs/768
	65LJEyaoO0ne/fcfNtfj7XzDwdIPfVhs0xih9lgbZsKGPj7Xr3GSxw75
X-Gm-Gg: AZFdTZcn0sqx2gJvRZC9dc+Xf3D91BWiHWJWFBL7u7tmzIxvHHv3Rfm+fgpwXrsgcHQ
	8z4EnPLJMa4o0knMxKAyhDBv8aaus6nUiIL1TtqylKbbp7mEKtf1RkEj1ba76KSEZ6ud+eBixoA
	qM6ysLS2BmbZT5Lp6ENC2a3q5YNVlONZf5IHwHdPvB50AOL7FKHdNuZyb1JuQ4Jr6JBp1Au+hl9
	4hPGC2pKvB0NYzi1B25lMnIV1w/tdkHsF5B2i1rYJlYUPImMIr9bAVoTf6jqIME5z6JUo36yg3+
	LtCexuWNSY1Wp3+QkVZgJhvRJRz2R7xIuF3z0HOLnw13sBSK3UB/Sdbh/6XXLM8lO2y6kyC2ImJ
	XLhFJ1Nz60oFcnfInt13CV7n03zLZa/WzN0RV/5YYsyOjlrhAn3B+0xqK8LsY7URGZztD55U3qV
	c2FLkwSkLjgt/tyXaKwqiYnjm/lF3D6Um8CQR+NzhARh4YeFcPxGjjc69Op9eKXHoBq7ugXAZL8
	1I7ifWNL/CNu6QJfcz3SUYVWZvgV1J5OpNq1xiqFmLF+RFYv6AZJsiBA9Kw50dStcqGHb9tiMT1
	aZGD9ZyjAnjOsQdk2gjW//yt+LnyCe0VTJ/8TVK77/JnHv+UiTpiRWJKAaBcWcPt1gqivQ8UOMs
	G768g3/boeRDr+LkMqYpOwTpUhlPjv6JdELztI7YFSa/S/Qvm0Gw3IDT++2DUs9gj4l1nAckr+O
	UkqyZLihg=
X-Received: by 2002:a05:6a20:10ca:b0:424:366f:d02a with SMTP id adf61e73a8af0-424367f1894mr4950218637.41.1797272672662;
        Mon, 14 Dec 2026 10:24:32 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:24:32 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] selftests/damon/wss_estimation: handle early
 access_memory exit
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:05 +1100
Message-Id: <179727156586.53.4795069381314079945.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>, stable@vger.kernel.org
In-Reply-To: <20261210021206.112209-2-lienze@kylinos.cn>
References: <20261210021206.112209-1-lienze@kylinos.cn>
 <20261210021206.112209-2-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Thu, 10 Dec 2026 10:12:05 +0800 Enze Li wrote:

> Skip instead of fail when fewer than 40 snapshots were collected, since
> an early exit of access_memory in repeat mode is most likely an
> environment issue such as an OOM kill, not a DAMON failure.

Makes sense to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
