Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796968677;
	b=tSY5ZDre5V7mbify8kqEy+qdbZwPyZYDE7APTTAI8/TDbKO7jouZz8c8OYO56h1/GEfj
	 iTXtH6mFjhnXHRUANIyJEenWq4/T8IbmHvwl+QGvQNWTHcT+2iB1SQUF8LY8F8KZ37CGA
	 KGWUCGsnSIOYR5Wl+8b34lMiawJcksACecJQf9dZSXxRiHLbAfPwbhMzKXSOgnlTWsZbV
	 9jWIqQHT7haLZdPIfBFDO9EMqV41e3OWNweNiIP7chsHnfodw0q5II5CM8fBP1FlR5MzG
	 0BZuo7cCOPpivwewPzMOaEUCz+5tupaG+5M0HM4OAslbtaUSsfO96zJ37pCdb2XqJaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=CuIMhqHthlfDb8ihX9Y5WtWlOhGemzNAmQCe2dzsFxw=;
	b=0lC1C1QX9/y4HfOCA9+khNUYhuq50jRol+Qyi9P7OvEoku6P0M3WfVf3PTEW64IipCPG
	 6uZuYF5sSOiXPvDrfj0glEEM+zyezZNMgJklgOI1LphMbEzmz/md6wFeY2WIDe+A6t3Y/
	 z71DsSUbDxv34OEJHVNa30cK+jJCCTdQN7KsjJDe73JYe0FbrQRQ/04sFFy1I3df/GLvJ
	 8BmjNdkc94g4BvmZxfBrYbtoQtSxvkWn3EfhZbPdfG6WIq1Mu3dBFu9MxpvnKIJWUHNAO
	 h6PoftARtKjOWUVdvBC7u8uXqx0czNiuZ/zaLk7c/oXDhuQ1Pp2vpWmrAGHsdnXdKag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXFZK7Pg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D7A606A327
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 05:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D7A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXFZK7Pg
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f47b6d9f93so3698325ad.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 21:57:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796968676; cv=none;
        d=google.com; s=arc-20260327;
        b=Z+ZHKaxsDAiYMs4mjpuotFuJQwfVNlqP4RwNKiD91mgCvJBJIPF/5MflGWLPbth6or
         BDBiXrpK15cF2cl5mjshQIAZWsfPLCyf+WDt8nQMCxrfDaZmw+Bk7lu3qukk8aAFU7wT
         vv6SFde5Ob5G6+cnhS28txRhsEIZqwN0xdpsVS0GCHyK7eBJmu02rDf6sP2VwEyrRib5
         DX8AKNqQsdQxcjktiOLEThz1gSEP98qCSLL6VbdlLSh4xJekWIcoWVPEtRNnTYB0S7A2
         F0BC5RhZip3yjFUF5QIaed3/zdwrNisYNM+wOIzYFRWW2dm7fjAB3Wj3nHnRJkqH4fSd
         9nAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CuIMhqHthlfDb8ihX9Y5WtWlOhGemzNAmQCe2dzsFxw=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=GGsvz2ptB8XjTzsyLyUuV7PCdezpBZYoONproDGlpOqawr4ZBHKJ1tNqdFs2eV01qn
         QSd9cdWxtlu9HpLhDSQWZph1K1uh+uj6ZaTMwQLEBcFROIfG1yKAVcMZyQAAk771L7JD
         YaKNx0bbVpfpTawcXJuv+dVm6DxPVQsXWSvGVynuDr++YRuXBmkE8HstHLC5ZCgtygx7
         RXYHp69qFxMSYJeYPigJ8t71SeuL0N5qjq0kFTwXXzTzJ8NkgXpm3toKDQQ0H5X4SFNI
         wFxNArO0k6ejAHAKebOb0mXiqhRAO3OulDzrPFOqgH3KhQP/nb/gwWgQnj+zzkLKLNAP
         XyZw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968676; x=1797573476; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CuIMhqHthlfDb8ihX9Y5WtWlOhGemzNAmQCe2dzsFxw=;
        b=GXFZK7Pg9k60lzAnCMgbcKSC1NHDR+6czO2+Q2hYbfdNnjRXjgwJ2GAyjO/KGqJXAU
         7shLJ+mlonJv/E79voSQHt1nSAUZCMYW33B4fshrqDNs/Ia66M76qK1RI76GyeXfP0EN
         S8/7mpqfuK2faMQMrPEQLGaV3LEweM9BClLbBC90kxXjIWo5mbeQOrmCKM/8nAGW0SBs
         WlcdH7XoIr9+XEWikTrwA4xDQnS1r87lpVSn20cg7/EcDcILndAmErus/V/3oQr0/W9O
         38jT3KXFqZKpKFc3g9cVhsElq7SPu5F88ZxknlGwpq23yacqYGfIXYAytxvzzjsaQ1+5
         sFJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968676; x=1797573476;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CuIMhqHthlfDb8ihX9Y5WtWlOhGemzNAmQCe2dzsFxw=;
        b=Hr1qhZe+YA2FOHSPSvUSCET6kAtH44W0atiJoJVTAW1NxujOwfArRl3DlqqA/05QJG
         iAjS2pHbOy8ouOQejUlHgmonlujkDaVVwNsejR7CSEDOC1w+O3ByuzMhkewfoSdXu/CQ
         VWBv3bS35dRwvafGGd5O2JR+FbtIGM+i1fl6OWR+Pro75tUHRK1ZgSWkJLL+3HS1bplU
         nVKVl6ezNCqcXgt06bLCV/D+NpI4tIePysbm4+va9aM+D4r+1hbGwrcvnGrrU3RlA7Yh
         9JWMcTEfEsnl1mwtZ3KN2WIZBR8f2YpPQp3Gnf4otPH9HUSED4fnlp/KmyU6U6KcqbNU
         4VkA==
X-Gm-Message-State: AB4q+uFo/TCBTiD5bW1/Zcsw3tuUXWSRL9P0Yjrhpob+0k6rK+l7GxYE
	52oAFQNcrYKKFCcjhK/o74VD9jWkghIR4bB5uspeZR7z2cdWrKWlXhP0nwmqBVVhXBOm/mTOoXL
	YiDc7p2ykrTRUKSmrOK+PggJwd2pp6W4EsDhw
X-Gm-Gg: AZFdTZcO98n4YR4A4Kb4z1pWcGu0HbJIXRVQXPHBGPpKj1hHqVjb6fu0+K9qe4yUNMj
	3wltPDNJXhAqjtoK3kJ5f5/lyr0zlIQQK3Y0Zn92PRccoGVMQehUJ8vykFpUdktUzAvuUk225Hb
	26JGdoo5o9l4aXpu6ztfAlf9VDYxGJC2qNu9LAtfgKzuzWjx9jpVlVRSnuG9eQB2ZJHrmxBFvhz
	nyU+lhnX7ZTebSLCdoV5TuI+bGGD9OO0QOx+dLLguL6tnOLAhQayDi5oiEyV2fPVevNeu7PEkMl
	3k3T3pgnytnNYlEUs004eT+0qvdAz0YLMl2kIuSh45aQXYCi/9K2GO8+yt8He80k8x8mxNcHQvu
	3qyw1upOpX3wrpqcaqp8MbnHBZYfogup8VwrsUSXC5f2oShvYqyRaDJF+4znbGS39i98LbNpAxS
	aBs3ILfbJSDZpivg90B5hFGhUsvqMH2/G5ylJ/jj9rekVppy77
X-Received: by 2002:a17:902:ec81:b0:2ef:df75:337b with SMTP id
 d9443c01a7336-2f47ba0afe3mr17085405ad.48.1796968676429; Thu, 10 Dec 2026
 21:57:56 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209133851.1244-1-phucduc.bui@gmail.com> <20261209133851.1244-7-phucduc.bui@gmail.com>
 <sashiko-outbox-258871@kernel.org>
In-Reply-To: <sashiko-outbox-258871@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 11 Dec 2026 12:57:44 +0700
X-Gm-Features: Aa3M54qpxLwg7T2W-AbDRipv7Ps2hV4cZnWTqRtxQcvAOl2ritIXUKWVzFEHV68
Message-ID: <CAABR9nFbmtFNtn_EswxEF-3sxFTVxW9BF6Sm9Nk9Q3ai-o9OiA@mail.gmail.com>
Subject: Re: [PATCH v3 6/6] ASoC: fsl_micfil: Hold a runtime PM reference in
 IRQ handlers
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> Checking IS_ENABLED(CONFIG_PM) && pm_ret <= 0 would still allow CONFIG_PM=n
> while rejecting both suspended and runtime-PM-disabled states.
>
That makes sense.
I'll update the IRQ_NONE condition accordingly in the next version.
