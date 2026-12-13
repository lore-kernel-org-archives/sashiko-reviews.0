Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121040;
	b=RVP8FwifW5To9bl8PjPSt0M568FXRK5iDs6RnWBrl25R5x4ugn6a3WCvj31t6fhi9Uvq
	 9IOVkQdvzAzBgpdlf3px/UHTL7OY5acODwjoi1zEA216sRoDrcc4VSqBw0rU9KvVK8Y+I
	 EE86QBdIoR0lBuA/Cacc3EN02bwNZmjTf7jzE8a9MY6DzCs3mNfzWBYQNScRVpG+3aqVm
	 s9os6AHKv/RcQ/3mJr1c+YpwlXWvHnAAnYwBLlHQipFe0wB+dduK05blIo3DemWjIFXDN
	 g/YGTvOPmMuPzqQ6wjVG1TZSJvm6//d/r0DfcT7o2fUX9tW1LD64uEz3Ae/VZH5SfTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:From:In-Reply-To:References:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=k6ODnt8nsfR5bGlvqFZrB+8sd2QBdi0eXmfXebNd4no=;
	b=zlgW3GWHP7dz2+G6eiUjSaqjBkPt+JKanY8xR+siUIhXnMy4EqsAbDrPkCB8ISsHfRv3
	 XUjiOFvuXKLp95KV0xcsiF88gyn6blpy07hQ9ptB1lC/JqCUaew0oYBsGwlVb5SQTS5Fk
	 cd4T7QUUNkEBemafI6qpFypABl9Tv27MrPr3KuBhTxB3puhYgz1HaohEyoDV3sgteLkuA
	 DrmsnoaQJ5XwRPOfwJZnURVGWyhFjhxdLmMpbmoquGzRJn0jQ6A+fW46Kak9BA+BnqJAl
	 VmH/B9xR4bpRqiHFqiBDXu3d6PA1AfG1UQ70volRsxMHjAA8MtXIdtjYHDo9Zs5FvbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRpaY0QD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9FE9606A32E
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 00:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9FE9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRpaY0QD
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4d07494b0so19092587b3.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 16:17:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797121039; cv=none;
        d=google.com; s=arc-20260327;
        b=PhDOneoWIGsFXrFIh2KerIL7UkgMUc9lzgLskSRaPI7/TQjyocXZgw54NWi/6KKXPS
         XOUdl3Q+2s0g6p/5BkzeLjMlz4f8kQaXGhQYlCVEIrsjxZlEaEefYqSjsLCQd27p5Mjb
         MM5OFmpX6XiTmY7G/TZo05BUDQJYRc0XgM7pXmtNwUC+WsZVDZbE1fUFAekfcDQOdox5
         eRT3O4FOydUy0yWnGi9g60IkibZxjfMcPJwxYRkHajLj8tjqGQGHbUC7qynfvM0ULu28
         Sa9XorWfK+X1jB4+9WOKIELzsqkVhFLdDLTf+p/cD51AJ6jlBHDeMFWN3FlXufVatHHM
         nUUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=k6ODnt8nsfR5bGlvqFZrB+8sd2QBdi0eXmfXebNd4no=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=aqDtdOpT9L3Fu2YSKNS0a3awdM9znAMyVCp6693xvjFm1OAfhD6rEM7vGD3fMEx852
         4c7pOG8+we+Lua8kXTdLsu3N/bFrODUyunjlZPL+FvrZ5+8A6BWu2j9OmscA4BlnT6L0
         jYN4zv0HvmOTSfA+yJ0M4NIXJ5+jVc6xgrBwzjuAgVZ7SeXH9aA4QjXZMTuq95rWkAS6
         7CdCdIF77q6tN/mjDZH2UDeTHs0ZVDXUZ1Y6UxWw9qjLi1m7rUu9d3kblIY8wStpJ5t9
         IIxV6kYewl9nkfSC21gKJ7lrj6PR29hV0nCB3Q7OvbJrTZyRu9NOkHBDKYxS/j4ivYyp
         6low==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797121039; x=1797725839; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k6ODnt8nsfR5bGlvqFZrB+8sd2QBdi0eXmfXebNd4no=;
        b=LRpaY0QD+iW2CV9H7/q4iu+whpEUaECJnLu30ZAP1XOO6vZHPv3BwwyeKX4gX/x9Dg
         m0YUHkkO4ENtWv3/5S3kQhMeUMrtRrAaG14IvE3lj5c+JW6im+klM9C73wdZL1WBgd+4
         Ie4EUl7g6KLd3K4RgJpYkHWVKOuNxCv5nhdn4fZZtFU5nAqebx2t9tqGKWDC0uhbBIwP
         7coihsfTTr1lj856m8Z55+/DLUTLAyBxTAn8RPfXJ4VoldokPbmFNA61kQiM9r08YP1B
         yzf1CyACvfTuLrxy1e1FmK8I1a15fMzB6Uqcpxi7FaB+dMOIrafflWhpbmBSOEIoGOQN
         uS3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121039; x=1797725839;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k6ODnt8nsfR5bGlvqFZrB+8sd2QBdi0eXmfXebNd4no=;
        b=0P/AYprspCmd/b0mUSOLL33LPfmZhoXIN9Vx5IcTATzTSbnn9ayYwdv0TzmA5ZR1Zj
         O8cFBYy3tWblP26u4QJW/DmV6N5f9t9I6j13uIj150OUM9h6B9Uqg30gSvov8e9xxGPC
         Cc9oBpWjzDipThuD2SqZP3G15bu40y9ec92nu//GaaHNwnd3bUKkjqT5HS7bHkZHU1L3
         g25eVn6GOOUjzYPmeg1PdIZbpFTi+RXgHOOvegpahV/FEQcwODE9oIc0rUAoRV766MGq
         wpqpektLV6rCccLpCpQLfA4OcZhUZthyzFMIINCZgHeQs0JgOSkg2ElutT0dQzqkVsMi
         5t6A==
X-Gm-Message-State: AB4q+uGDW2+94E2e3v8uCYozps6fO/RXWU/hPueFpeIkgZSAq9LqZb+w
	lyYhc07mAZ5SfAJvYL4p4GL6kOvNVdiw0IQ8GQeQOoAkCOh2KuiD2Glf/q3a2Xy+bKxnf+ntjRu
	G0bfLVCpyEo2Ll0u26ZOKV+9+QNn4csEPVqXp
X-Gm-Gg: AZFdTZdGelJiE4zbrsHOtsbfQAozVTi5NDNpm0oZ6n5FvQ1dh+wZ5ws32yWRzh4Trms
	Rlp70QAuTl3WbX4F55Xj2dWPkcS4q+CZr9+UVM+Tt5LKwKhw9jr2NVs7TxcKkVb5zOGo2Lj1Skd
	mhfTDrn61VN2JWPSP1NnI2AAzlrVcAJAitcHlAy2NP6U5BLB0hxQagkTDPhbD21uVfeoZMz2LXx
	HW/o8feftqhUwg/gifU1NVqgWCNrdiaDyVKszxvHrSgqW3bT7WRHlTP7NUBlqiwFq8mIF9rAlaQ
	o2PtSBOc+1hExkR6cdNmusavJ3jgckyQyXo5XjO1nEBON9tryGy4OGs6eyf8FJobHvqobaQBHd3
	d7IbyuYk0Y1EB1Hc/E/4GtHns6610wxoKjvELPbBfN20XQi6RTiZAS0/pD8a0SWcAbPHLp05JxO
	Sd0gbcEOMJk4XfQxFNz1gF6kagTI4cheqcoiMn52YIDohg5o+AOF8jXv04HDgkqJ9CC1VIEScRa
	p7X4XMoIs87/o8thK5Px7NFDK6IxMwuLxAa1um8Vg==
X-Received: by 2002:a05:690e:11ce:b0:67c:2ae8:dc65 with SMTP id
 956f58d0204a3-6805eebb8c3mr1271167d50.46.1797121038930; Sat, 12 Dec 2026
 16:17:18 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 19:17:18 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 19:16:35 -0500
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 12 Dec 2026 19:16:34 -0500
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-266089@kernel.org>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <20261211-mt7620-ethernet-rfc-20261208-v4-5-9c7c415f278f@gmail.com> <sashiko-outbox-266089@kernel.org>
Date: Sat, 12 Dec 2026 19:17:18 -0500
X-Gm-Features: Aa3M54rxrQB8XLBGX7R_T72zg9oixsU2Jqx1Ul3foamlvUL0T6KEcn2pVbGpFXo
Message-ID: <CAKb52UQkhXkkJKgKCp01Bj7r8D003X9XQFN1fta7wg5_YAEdFA@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 5/5] net: ethernet: mtk_eth_soc: report
 MT7620 CPU GDM1 statistics
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Should rx_checksum_errors be exposed through netdev_stat_ops instead of
> adding a new ethtool -S counter for MT7620?

Yes. GDM1 counts packets with a bad IP, TCP or UDP checksum and has
no per-queue breakdown. In v5 I report rx-csum-bad in get_base_stats
and omit the private statistics callbacks for this MAC.

On MT7620A, three bad IPv4 UDP datagrams increased rx-csum-bad by
three with RX checksumming disabled and by another three with it
enabled. In each mode the UDP socket received all three valid packets
and none of the bad ones. Repeated ethtool -S queries still returned
the switch CPU port statistics on the DSA conduit.

Thanks,
Gleb
