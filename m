Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.193
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796992121;
	b=iqAFaU5S5k03P3JGTkESuWL0nyAsrMr8ufeerZDWWHDNuIzN4SisPpYVI3eEKTrLHCfi
	 CHv5l44nnu85Yxaj58QZiHSHBQ74K9jbi8vRTDBfV1cXIXLNgkxP/xp40IZojhfWs/nYW
	 9HzkRCB2NUSaGqFJwo1NH9pIGoljpzfkRHkES3iq7J3zPVhXizlccVZ74amSryDx2IM67
	 G5gbkj/zMUIjK2OBJfoDAshhnxnx++WWcFL08X1uVxEtRD5QfoK3yah0Z11f6Q3Ar/CgZ
	 Lu591HZlYTcWUrgGodSRtINlUaM7Iu8qiQis4tlLxx5C2jTdcSENV1kmOuUMGzgwt5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Wiy2PVBLIxRf56LeneP8XIIKi+xM44AEJZPuxxD7h2w=;
	b=hRgF7TMGH986wDAYvWDo2r9w79+E1xp+3hhI7SKBIW2vkMfDUe7eXxZeagyO66Fcb8zR
	 bQDrTrfEI9/3jAEuP1fhaSe57neMNTgheIUtvT+uNMVud+jf18vXP+wM5N2ChVa0i7WRs
	 B7QDbE0KjenGbybltudHDYm2QtJrA/rkgxlMwC47rzFu1uYUIKdGOLwyjXdPRWVNwo08P
	 yujKRCPa4IOLasaGF6opxXzeUcBq8KdTBDuJa1PywtvKls9o+rLQ9LEx+UXRgWV9BEynq
	 q80ovIPy4hNZgX9ZOZkxNTxlA5XPdoGS8KQRQUrrwy2SvjcRS2xRljI5nCS1RHkinig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcQLAWgz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.193
Received: from mail-oi1-f193.google.com (mail-oi1-f193.google.com [209.85.167.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E330B606A68D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 12:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E330B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcQLAWgz
Received: by mail-oi1-f193.google.com with SMTP id 5614622812f47-4e4a4d77e5bso363149b6e.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 04:28:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796992120; cv=none;
        d=google.com; s=arc-20260327;
        b=BNm1ljRzkQeBono6FWmRrxO/HlDSxvjZ/wjweHnjk1UE4Rdc0l/iX/1n/Uh1UaJ7BF
         qFwGy3KG9IQkNxz0YXm6L0wot/yFHoMHp3pz40bxQJPquQ5NAa3eBkdbuIlCWm42efDp
         dQ5qlfKnCziAT/Ym1xA485ztP7u6AXHTULcgAme53i7+wAmRJw0G4b2Uv5C3z/1ZhoPF
         +g9lzrMynVmxNdJ6gVXBMy32VDN5C9nftukJqPTJ0LUUgz9rLBR+dOKees28IH0YojAV
         iTfsUv0glfDuW60tA4whPgSObkNd6gKfuNOL4JorVMf9islLMNbwwzDtzAmY5bcOtCrV
         fNGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Wiy2PVBLIxRf56LeneP8XIIKi+xM44AEJZPuxxD7h2w=;
        fh=/XafWwXInU6xSAMitUKTVJtcnn7zkW/jx5Qszu7SSug=;
        b=ahTz0oZEWhqc1Vk4YEfZ4688UlnGf6n8j4YVz9+eUiM9ebsTgaT0SscNB4/ars7zlN
         aINtUyZGSQlGpOjeuWrt8voPgYgBkVYnRsFyh1p1bib+g0B9XZS57/7w+IknkcZ8qdES
         +vzYjD7RrBhdeCj5DQNb/PnEhVz0F2htERQhc10IY/ik4XEbM4Ba8as56HRjY4i1jxoK
         GjGOOOiBHrk3cAZJ4IvM8B4zNVKexWJ4zoAOt3cP2iIug31+omFbcnL5Dmvvk6q5KwJc
         IymzaR2NDV3kDPZXQXmxgvZru/71jCJLUWU4qaWMXxQi4UQeAqVzpNSmaxpjsV5K0OEL
         x84Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796992120; x=1797596920; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wiy2PVBLIxRf56LeneP8XIIKi+xM44AEJZPuxxD7h2w=;
        b=YcQLAWgzwHOI82KZqPXKMNFkPjLXg3bVh6aUvt4pV9nmSg+8RY/BmlRHEtTvmUkCyL
         4xTaF1Zpf6RkUDVdd+kF2oQm6PDB9IR7L7sb1GudDVf0TU1WmcqQ81XVKpoOnA2eMPmJ
         3zgoHNnNB90Ifh8rjtWvaGmPkHOG6UpNElXJe/pDhCtmQqZBL/nU8StMaXxSkaZbREZm
         dbmI2ggmD0lwruVxNiIsY2eYy52Fn0S8zRpKRyQrVY50JZyQ+tknXCuZaB4MKVm/dgJu
         N3OGi1hNzqFZxVfgB783WP29E1V1Wfx6AgrO+ADutkIajeRQq2lcYtoyfocbSqUv5+YZ
         vJ7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992120; x=1797596920;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wiy2PVBLIxRf56LeneP8XIIKi+xM44AEJZPuxxD7h2w=;
        b=iLmKmp8todHH5Lw32qy0xcubxcAnvAFiIEkhpziljJclyJcc7hhUivIjDfOhqdg92+
         EDumF4bEXoVdA8YBoVu4nH5PhRK+xNS3b6+AjWzTIEDIZpuXvkA9qjDmVwyDfw3JpISg
         82dkrmU+PAqzo5dYY+A/oJ8t9SkEqcOlZaQTaZNZTqNMSl322sKWpw5A0q8m434wTz1P
         mDJsgFQN3Gi/7QUQBcFsQENV5fw7nmf6AayQBmA4AQXnKhG1wR9zfWSlC7zk1q0Czo/+
         adCiA+GHMAN0lUhdF+Ur+szcdpMCKMis7knkXWydsUYkISNLOL8fQP3YLwSwaxuFu9Cq
         UZEg==
X-Gm-Message-State: APuU4Z+rOlSxJzxjCqSYzXvIKIiVTNmlUJtLcL6rKOhVrF4+k8A/pthV
	kdHCcP8a39jPfQS+EUFpRZ4yq+ZLILobdkXcuSX9Hbb2L4FAxG2cpof+Uw5sf2xeyjOmYpO4KeB
	VO755DY3KvIThlgZTODb7EctE/85bMwPj9qTst+Weqw==
X-Gm-Gg: AZFdTZddL25iG8T4am9pIEYyNfbtsa2AydxXUoG+GFk7lO9ju4EC2kb5CD9795XuHvz
	OvJtP5oDrO47A5fdnQiH/MCZHpFe59ORzj9vA/tfBKvwlbL95CRfRaUQUD89A67t8JSCnjdbnWr
	eC1OuJGBhx11uOimnTckLIHn++QekfwHeAHemLnOnl7FSzv86G9wQsy7+fqYqk9g/sk5EVQF11u
	426bP6qsma0MDUutgS+4NWG02hnwGgcrrDeTb4GGI9HhiD+p19OjkUmjLqBBlUe2D1mNPJ4fWyi
	kICRUSqvwOQV0weBvqmQocxX387uq5zfyzGixxu6hv7FGBK2FsetA8McOpkGLCvTCGX5ewWdqiv
	O6gcGY9raR+l4mmfcm2reG5F4DHsJKTjeKLCW33wkQSlG34FY5Krsv9IKtHLtHv6x521e5vuwfQ
	Z+k/PNvdzSxly1rrT1mVBxk5ZgyFAnEx9O6xfKtHPLNXTUC9itoXpI
X-Received: by 2002:a05:6808:670c:b0:571:d883:d55a with SMTP id
 5614622812f47-57fcf4ef102mr978135b6e.34.1796992119822; Fri, 11 Dec 2026
 04:28:39 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211115636.3076-1-dennylin0707@gmail.com> <sashiko-outbox-263344@kernel.org>
In-Reply-To: <sashiko-outbox-263344@kernel.org>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 11 Dec 2026 04:28:28 -0800
X-Gm-Features: Aa3M54okDBeqgnpOI9MgveACxmtdWI6z6I5_nhQTB1ncfk1So8GUy3nSI6CKC3g
Message-ID: <CAGEkeHdc65tmWQ4C+pxsafQ=RMqTm9-yNHw+j-Nr0b05GhFmbA@mail.gmail.com>
Subject: Re: [PATCH] usb: gadget: configfs: fix length of ext_prop data
 written before the type
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 12:09:07 +0000, sashiko-bot@kernel.org wrote:
> Does this need to update desc->ext_prop_len along with ext_prop->data_len?

Yes, [1] does that around the whole chain, including this branch.

[1] https://lore.kernel.org/linux-usb/20261211045558.71072-1-dennylin0707@gmail.com/

Thanks,
Hungyu
