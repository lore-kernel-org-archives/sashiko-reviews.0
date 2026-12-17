Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519721;
	b=WQORsoHk1dqhqNxhi9GvmQ3ZUsSH3LvnjVQ+r8LhAg1hXSjVVsB0YHdF8nUZ7rqHhJ53
	 Y0tyDeIJ7e+aErrQtNxfey0pX77EayuI0oU4D6d4BsQxu0Z5HCsxscOIV06DXBeK/o3zz
	 N5ZpUsD1F3OOCyaUT4/1RlT53VZL88tHdI7fW3+oSJdJNb9UyeeVNyqnYycfj3ZAgVLTa
	 y4rI8nbR3B3USs4PS0FutyIBv/ht6u8rgGULe+MxyshQBy75/k/Ryssq4qzzcOOFFccoh
	 /dzlcNhVgBNYtNTAGjhZd0JRamurlSAu5StM8/nlMjJwdy0ES4CeaQi4eTua8CEspBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZEKbvDL297CdR480/mRWw4VW5wWfVeK3XKj5jIfbPJI=;
	b=bFFGi3R1tJfupNdlLBsEM38JEzg9XviLV7EQME/ByT4ZQNZ5H+t9fVadkAvJSzKUosnl
	 Ju2ca6+qe+WR+blsKBhpyKet2inxtpv0q7b6uYShouq/BSk66tVffg1qf93XIPOYBiy1V
	 hBjjGiEqLF+o7B68XF/PuHpnamXM7ZpdW1aLfGfFXVKhnhmixX/VnwQP4Q/ZpWzPO2GDz
	 u7Y6/siKAuVezwf7YDDFGDhCm/Rr15dg3Z2Mn8FiQpN9Cw8L17U3kOu42FjGRdYhLNbzu
	 1oGYgToE8CBcTg3f423tGoas2jvu7IZKAacbybdAyd5wBBCwAisEppPaNtydLYwA+rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOE012cM;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3E4606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 15:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB3E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOE012cM
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-860f0ac44a9so265523a34.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 07:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797519719; x=1798124519; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEKbvDL297CdR480/mRWw4VW5wWfVeK3XKj5jIfbPJI=;
        b=YOE012cM8q24DsYUMY8pdITBEmZGRZt/Za6unGcI/EODYyfHbuk4pXT/WBeMzU1KRI
         9J+1yoJiBd66M70wcsMO3q6o3R5uzwB0qqT8s/CKbemwPBvxWNgXP58Z7insTDdKjz7Q
         ToJG1ldwx+v/Ia6K1h3poygrxWJoukimwAz2WtLmEUuWEwPVWO2sPJ+jL3mQa01Qy6Gl
         dkNQ6BiLMkxA3zs+GzIaM8NJm/0CaxytPP6GDp7ySa7404AdePMb6qFVWtxyos8mvEyt
         eCv0OYOXvjjjd9uRfwpKY5eDT7gqynhIs2c9qbYmXL3vMnpir62ATtG67LxrX3AurlLW
         lSNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519719; x=1798124519;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEKbvDL297CdR480/mRWw4VW5wWfVeK3XKj5jIfbPJI=;
        b=LVsCOQ/rtcuk2c9g4sEfw4icffZ2/F1qrCMcZITeSr+OSz0UDgsg+RDWuX8fvGB1e7
         m/YyUfq5Zd6jy8AGcce+/1WWhwLRzcxRUpyBFqTxhsyXYo113Wqk4FdKBd3wwkllBDqk
         KNMLFw5x1HU5Ia2NFkV358/UL2sW1/Ga8eWN3NADZWJ7FqBwIdxcGwhxgUtRkLyWijky
         EG5nwJf8tVBoF1dPLiike0aHcnN/odYnV+x1o/futU6N6/hl6HeD39L/ALep0jN/nfmS
         Py7esGs9vIiSsO9yEfAPcQth0DJHKXmDe8qff+L15nCRqk1ezavAqn8uJCG74hKKhlTn
         S/6w==
X-Gm-Message-State: AB4q+uGu76EaUXl9rh5NJMeB/6+ubKMP7GkwGAbaBEv4xCQhg/TYeOi2
	c1oMRjs+EKfW+ZSkmZUcnovD5scyFgH6X/j8vWYS0xyUI32q1m7IG5gy6HomkgCSTrA=
X-Gm-Gg: AZFdTZfolcZnSpssSsKO7enMvLgMshUcDTkyX6jYLl/LiliEMVvAOjkC5OPxY+nhGaf
	tzTUhH50ACEVDey0MXmWMCYtuTTQbsn9ABsbSn+lSNMVlrg/Sk4vkf6cZ4Fc81722KP/rVgW0Jb
	BD375Xw/i0Q19YiGizxq0GNWa9ACx0Qlm/wEl4uJHBy3wrQRd0WGB7yLaWtfdBZEFSX4t0rfkZF
	ZncJJGa8sOZrctpwxn5fSf5E9iVdHKx4/qAaqOobcT9yRJnYGWpv39DoQ3NouNjDwWDGpMaKI8J
	2NP1OvlJfAme8Q+mQAjEgIrmBKjvalqyNqJJ9qxXkKSDFzVD11YufoLg3ld/i7d9HIbCcgvA8Vy
	lfhl3dAD+AhjKUtJWEztBs5v6fYQKp3p2EDNBlmJeCrBKY4c3zSVYtNGnqd3lMvmtmpAFm69iwl
	DDfLmjJu3M8zITbB+SWKahXmT4vWhYqJ6RrJcUTcl42u5xZbPws+8dQxk+wcTXXKlr33+TDeL48
	Lr27jtRisf4pBAXVCWCI6BcUSivnEqwrzBcwjN4lh9GVQfR1LIS9TPYB7yTVmhgArV9KqMo+4N4
	u58tT9sqM8dwv6eWPvwiQZpYpZqE9mJPE/FfZUAKPzfSgLnL1y7bBrsOFdfUIoYzBQE=
X-Received: by 2002:a05:6820:151c:b0:728:b3fe:18e8 with SMTP id 006d021491bc7-728b3fe1af6mr219238eaf.69.1797519718682;
        Thu, 17 Dec 2026 07:01:58 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71e01122e7bsm7223450eaf.7.2026.12.17.07.01.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 07:01:56 -0800 (PST)
Message-ID: <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
Date: Thu, 17 Dec 2026 09:01:55 -0600
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <sashiko-outbox-274606@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Both are valid, thanks. v2 will hold a runtime PM reference until the 
work item has run, flush it in pcie_pme_suspend(), and only clear 
port->pme_poll if the port’s own PME Status was set.


Best Regards,
Ryan Brue

