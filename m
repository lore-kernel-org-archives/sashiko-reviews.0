Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374416;
	b=Ee06K63XSPiByFOVmDtuQkNEFyj2E2DEK72VkdBqwSGV7X42gFglJOmE6EGNcDUqOgLJ
	 5s9ut6qFroB5NUaMJs0xQo1/IcJfQSdGVDTz1nEPTFmozDyUOfYImHDTS/c5l57AD1Csy
	 NJwE974qjZIf7/9n+fE85ycI1iT4tKbW1KvkZ6dQa+RxGcHMgFWpd5z3o166kHYlx49Rc
	 xRsXGlkHc7StBdRNY4ef10vHB1h9OMA8MWGDJS78FmhQP6BfoasY8y7M0PNqvJleDMJhO
	 VAU9tPbjd24tMNdEKERq9YxpqftUf1pZwoUDBNWADVSijVQMzwFdfFt8g+cQIN2f+HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=U8oatS4mSnc4owF6dHflt1dBeFBlC5Z8o18m5VYuZt4=;
	b=a5Q0nZsEdNiVxSg8LuL9V21z5veW4cyVj51vVesTEXiAFDrSBvBzarczTkTU+cVGdiLL
	 0YrFtnUYdMHLRYXTXzx0ou4nfWToVfT+pgBOIA95Axc7/ckrRkYWoaqi+FWpk8W+6mcgP
	 Sduf2qjLODnzdsxQQ6gskTL6YaIddEXlHisH6OC1opZZuuXkSRgb69gkrD50Uwaxeh4WS
	 O1vbQbVD1tsB3tPN8dlwAGgWxx4tMk0y8SHlAaxRzM+GI6sV5r2w89rNA3auT3zGlwrpG
	 oWfO5KXd+wkiCbF8PKp/E7XVOmeqRpJOQ/vI+m+EMf5et9h3dFQj4G93oduW86xnQrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQ+n4ZCY;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC774606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC774606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQ+n4ZCY
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd81927addso11968365e9.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374414; x=1797979214; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U8oatS4mSnc4owF6dHflt1dBeFBlC5Z8o18m5VYuZt4=;
        b=iQ+n4ZCYB2ZHp+zT+4GBy1G1BU2Fku6JT9TW3YkAJl903PAgwlvxzAjAIFpu8qAF5L
         ktB2nFfdKF7WiIr4w8fXF0N2j1wo6y4svzo/cyu7HkEAlwvk8Vz7u/PHQK47/3T2x4up
         4lDw+hww0t3zUAIKFAM8Vqz/RGe+GRJtNZl9h27pJAC5YpwP4XbbPXRHD9yTJR39blGp
         22doofejZ/Nupfht6zfpIjSmBw0YhOHQES8CTCgxmbd7D0s7zqqfbT0YmPGy8oXTP6QX
         hVx7xOGSCSMZdC8XytrAFHpiE+GvNFb+WiXZv8ZtSThhmJ57Y8dcOX4iEWGmYRKK73PC
         3whQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374414; x=1797979214;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U8oatS4mSnc4owF6dHflt1dBeFBlC5Z8o18m5VYuZt4=;
        b=qql5B6DE5MRbT3sy+b9FChl/J9nqYZRgRZ2piJ1pBhk39h77Xaad+EX7JB5BX7XdWE
         zRpJvMQ5ID1sAdgPgo/AotG3GG4R9kme21sndqUhLG1KJz6dcnalYPdCrLVQF4vXvY+0
         8Ps4VjIbZW6POYHKFL/nYvz1fJIwyuTgASeK0iuwB3ELDf+KFivkCjmzN024rEqdU1e0
         Cvcw4KIwBhm5lnogfR3Jq94k7mMby+N0hKW+ksQYzH5ngjaV6PLqycfHfg5XXJxug5pX
         1s1JU+vTz7pmMILP0f9EwvRN67VX5lVhEvx2FAwZ+3N44dsp2eZixogjl+Grd+K2jAhl
         6TSw==
X-Gm-Message-State: AB4q+uHod2UFPwq9uQdg2T0mlunT5Ty92hM0fqUipFjMIp/fL4de6VbW
	p4rjQxy216CltQtuyACcumZuQ8YCddpnKKIGXq1XQgM2u4DQbSElqrAPTiFx5yDl
X-Gm-Gg: AZFdTZcRjG5BmxQ67Hqezfns8jIkUSnqM9QUifcL4vu/SRpOgrEZGXXcx7uYUN8umdB
	SMcE8+JaHErLt0BEKt+fJ9iZ3RZwMjStuoDtwGsBZIhbfQTVqgaq6KHT4kCRXTsH11qWo4Zjz6P
	anxFv+fJszx4FAG2pU6kmr+IBkqu3jjcfRKzcXFgzCUvJztGGeGSRzq5g56LffHdoWh5FlUPwlq
	HyaEHPkMPTqFym9V9rc88j4i5CT/3VNmUuXRYeV5CiP20mDli24tvwyQpR1b1U4O6cyP8BCKflU
	StsOWZvv4LI2ZkWEokVpEDothFWB6yWOWl0XtxPatVGeFPTtCV/rkyNRxr8bwGJGCM5+or2ofkW
	1nTR6rtVWw1XWosKRuFN8LxG7tqizb8g/O+Xoxv3dDHzfhOinXLQNPHkPGhIUbP9PpOZtidjQ01
	L9b5tHURnI7onfzpAo/41mS4YDLwrrWJ7geJkQyXANmwLsFpJTBN++laylwyh9lje3SioA9M7Nk
	AFAYv6RmNnJUKX1nEbOP0ZK6nb+3tHLYx2GYNpQjtwopMi1RAXT5ycq0gRr5vjKSmvQsO7oUkfq
	xD78eHU01GmT46iIeVIpt9nugDMfV/j2Wf90xmnSgdhtnNpG
X-Received: by 2002:a05:600c:350c:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bd92e6a007mr12486605e9.31.1797374414148;
        Tue, 15 Dec 2026 14:40:14 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2898sm81622035e9.12.2026.12.15.14.40.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:13 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com
Subject: Re: [RFC PATCH 16/25] wifi: brcmax: add headers for the BCM47622 802.11ax driver
Date: Tue, 15 Dec 2026 23:40:11 +0100
Message-ID: <20261215224011.182331-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266741@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-17-wafgo01@gmail.com> <sashiko-outbox-266741@kernel.org>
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

Thanks. v2 of the driver comes as its own RFC series with the DT nodes;
PMB and bcma go as separate series.

Fixed in v2:

- struct brcmax is about 11 KiB now: the STS RSSI table is allocated
  with kvcalloc() and the per fifo frame tables with kcalloc().
- Comments: BRCMAX_STA_RIDX (normal 1..31, probe 65..95) and PC1_SB /
  brcmax_phyctl1() (place of the frame inside the chanspec).
  rxhdr.h includes linux/bits.h.

Not changed:

- Slice from the core address: both slices are the same d11 core with
  the same ID and revision, the address is what tells them apart. I can
  move it to a DT property if this is preferred.
- Board PA data in the firmware file and the 28 dBm max: known limit of
  this RFC, the driver is RT-AX56U only. The TX power target comes from
  the mac80211 limit. Board data from DT or a board file comes later.

Wadim
