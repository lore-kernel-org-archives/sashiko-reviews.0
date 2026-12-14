Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272832;
	b=5TxW6rf2fy7t0hTtjqEnMCtIv6SwsxH0djt12+25zKoxFpg0Q3wxLoHBU5D/62GE+Ctz
	 bi8VR8JEfxVsUm+0aEDkBugmh385xM8N8M3CFLUeQ3ec6MkZExjO4/5Qg1DVbiHTj5yjF
	 YknVS97WT/oqsi/8XLj1Z+wrw5dK1n2faH3Xgim6p7Bu6pB9rJM94lNLCn5nF5jcpDI83
	 +UDPWUXXvkqLmfB6gKfGkyqrAWY3BWMhmgd6g0Bn+lWtWQqmRaLZ5tn5SrxiIRGm4J2dy
	 +JeLjiX04AYJ99l6EP5gHy3KvVEJIFhwJyiCM9AcJL8srDgbAqP4D9lOy8fKxP84Q+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=GAaVvGsrz6JhXL/aWmQv/7kvAtOgTEEu6IuX7gtGZq4=;
	b=QsHM3UUvAoZFCj/ky72VEWhbVA7FB79WN71oP4SFefkXCbKGq6KYZAtdHBJ14PQTu0kO
	 +NvBwsEuhFK0+PUsXLSYQ6nxBsq0ZSK/2j8Zbw6vMktq7FgyAq3mBcFroi9uKuRjcO/+Z
	 hKf4CrPlDvdp7FFLNRxucGs/N7r/F4TOxzwY+3T4ijfv3u4t0QoA/qHo7psfGkOh51+MM
	 Z9pwU/TpAH+yiYc7DgCZpOH8PHOtt9zHgIVwTPoQgiZ3ZRhUVj4QVOm3wnsBnb0SCjFb0
	 4vd6e6obvx97JJcYeOeiG6HV9JAStuml8tbzt8mfX+WxdUrKLy7FIziFdkiFIp5VrHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6+VhJAw;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7138B606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 18:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7138B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6+VhJAw
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b17ce7a2so547416a12.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 10:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272831; x=1797877631; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GAaVvGsrz6JhXL/aWmQv/7kvAtOgTEEu6IuX7gtGZq4=;
        b=P6+VhJAwxyJrXMMQUfLuxEddwRa3SYNqUtZXo92UhKfYqTuz7qQ474csoDq0Avj5yG
         e4i3yXWHfncfAREEXXQFe1LghYkFkiPYASHcaJPgaw8mcN1q1TQMCBZe3H1/WhBbZD8r
         qK/MFJUNvTSa14kA7jiXFN5oziQGelIEq7rl/hE+P5ksn8R62abNLIH6U4GJdgNYzJSu
         ug8CeKycOoYGitR+Kw+ttIgUVwCEhW8xyMjb2Q5nPQ0yxXYJXKc6d1PP5QVBztDyyD+3
         J5eZ+ivfzgb4dn4kReCzvxaKGeVwJVjiEfYBIbMiWXL7LDx+yTfXBGYxl2TAGODgf/np
         Tgbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272831; x=1797877631;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAaVvGsrz6JhXL/aWmQv/7kvAtOgTEEu6IuX7gtGZq4=;
        b=jsvSuyV3qTDtq2W2nZLeSF28PyuSZxEZfCz0feFof5K+IswJQiL88WF8xQyJPB3Y2Y
         WGEfweuc5dZ1jgT03uT383WiBv0NtdzUbzUr4PY+2wTw0OY5T/LN0vHbHKSSCMyleIsJ
         I3FplWdb5+ssGYo3NF1b+LwY+Q4jqmUG1C2hEMsNxa72yaT0bGUq6YpORwx+ltjP3BhK
         X0Bm6RmCtOl4+XgU+mqWrga7qiY/X/RSJgec4UmXFYkcS4RQFNQ8Wa9F+epSu+7ei0p+
         uAFEIdEI5HSdZv3A+kcbxUkru7yWHMN+6d3SvA151JQ52waQNEv02Gq5u7AF8ynyBuZY
         JFWg==
X-Forwarded-Encrypted: i=1; AL+hErGSH3lzUswjbJXAmDXr2UEX0LX7prejsD05NAuCP/WkBNyNgS18lgLlSijnHWRROkGgXPRODDwimxk77k6N0fk=@lists.linux.dev
X-Gm-Message-State: APuU4Z8AXwLDClrhrQ56nybos9MAUre/8vDod9g1u/1J8+OLDu27L179
	/JozVr2PfJOUnW0MuDTz/nZp9SIcPHcv7n+FC+bnHWIzsI1E+YUwqROc
X-Gm-Gg: AZFdTZfk4Ek+LAvvCv1g5GoVAh+TLvGv2VIrbyPlS9qUFGZ72vRj69+Dm2dDA46aGSn
	lbLIELLkigzA34z9nJeRm4jFqnI/mC1T0jMGYPFunLlm8B6+wD+3P3/qMIn633wqtYyfIaFlmiZ
	raSO4FEtHCuXFm8fIbuUZ7Ni8Gy9ZTnWFFT7FYcoGAHAWXpQMdFgPJL+D1TMH5Ngt64DlWNXXHd
	n07xQfctuZyF5FZLegxv/IAsN9bJp289V7P3BekrWrKe0Pwrl5VVutukVTKbTNsjZ23xX5HCDyL
	cfEXMol2zsXq1eCp674//JRX8jXSmuMVw+hgNZsQZdQ8xY6TbzBm84VTrLZg8BsVsx87zB8fMev
	RNfZOc7KUVhf1GH2ADBIU0D5s9cwnTd5TwKWUaFlLNxfH7iWxVZsyRrcXvoTWTWez486LLiEy5B
	/48PuXvu3eFKcDcP//QjS6d1nLBuJaKjmykB6FcK0kGa++YGmSnfcTJvscMQwIjzaP8BKZLzRET
	OplfS4dQJ/h9txzdcdo7V6m9H/Lv1p8JCW4wyB0JPS1ftIQjgcDVtLsCUZo4XunETKDkqBcRm6q
	8JzhyTxvBlyOQIT6kb3fOQRlc2bFSbDcL22AZ/r8/QfIxew5wSsrDcLC05JuNzDi5Yxj6zRixCJ
	vaLE3yfqVsKrGKgoriBVY3O3O6lMNpxvoQAmzXh2a1XO+aN7zTiDQpoRXEZtyAg==
X-Received: by 2002:a05:6a21:8216:b0:425:f153:f9f4 with SMTP id adf61e73a8af0-425f1540ae0mr2150867637.92.1797272830855;
        Mon, 14 Dec 2026 10:27:10 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:10 -0800 (PST)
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
Subject: Re: [PATCH v3 1/3] mm/damon/tests/core-kunit: drop
 apply_scheme()-internal filter tests
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:21:35 +1100
Message-Id: <179727249513.36.14550889476002583128.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Brendan Higgins <brendan.higgins@linux.dev>, damon@lists.linux.dev, 
 David Gow <davidgow@davidgow.net>, 
 Donggeun Yoo <donggeunyoo.kernel@gmail.com>, 
 Jaeyeon Lee <jaeyeon.lee.dev@gmail.com>, 
 Jason Angelov <jasonangelov@ucla.edu>, 
 Jiayuan Chen <jiayuan.chen@shopee.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, kunit-dev@googlegroups.com, 
 Kunwu Chan <kunwu.chan@gmail.com>, Lian Wang <lianux.mm@gmail.com>, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 Mattathias Pinchover <mattathias.pinchover@uber.com>, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shu Anzai <shu17az@gmail.com>
In-Reply-To: <20261204234637.93274-2-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
 <20261204234637.93274-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Fri, 04 Dec 2026 15:46:33 -0800 SJ Park wrote:

> Those are testing core filter functionality in damos_apply_scheme(),
> only because the filters are applied in damos_apply_scheme().

Makes sense to me. Glad to add more cases :)

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
