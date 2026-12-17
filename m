Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531438;
	b=QXounVF8e88IA1lLogDySxestL+hE19/d1pQJXSjlPPs1RUVW1g/N9B0DKCo0gky75X8
	 rmb7KGwcUVNpTMc09Xtm8+vc3vljZauRFGh+C/J0dqr5WMl+A/OgM5tJocWYmGBi2V7IN
	 yp/QHs2BiFBdm7IndVdQ1YBzZqeOYDPhjdPS3Sge39E5oM00JdDGHIXJLboxg2SxsQp2I
	 MXB5zGO3O0xxGTup5djrZdnk3MDwN783KLWJl7fqjKcmLWCGwjv7++ivoIhaTE5boAiqM
	 yQwJ1OYkedB0IfaL1/M8Vy9nxYvJ7rhWew5lh4Z4SJHa1w66ncFQp318iwHWJTWaPbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=G/Xd+EoyEKaP4YuvW+ITTsFbhINf51GSV8wQUG8evXg=;
	b=Zx/Xul4OQEbR/tiy1NF+MqHxrKpv79VMPDRGy3UKFtruO41yFAw6kWSpdbbPwUcbUhXH
	 EffDdcvUSdBTWkJY2DwBnZXdDjTbf76NYkeJMfUnWMqohga+FX6Ig//rNJFCgNsJouqWL
	 XS4qTu38izMeHFX6jq3kq7CL/zso46hhnM2t6A9jTsIwnxUS8lqtg1lUOT0n16rvTzpVi
	 tFiAP9QdYQFcXsoHQ6hox8AnBSlJhi/vVNNLGJUr4bbK+SGhEwIrcJwIRMnqHkimj7eir
	 wUcXILngwWPhFF08Ez+MOQDFqNtPTd0wtZWbZdcAiQblI1OyCGqP8Ekl0edbphvD/JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVj1bv40;
	arc=none smtp.remote-ip=74.125.230.201
Received: from mail-qk2-f9.google.com (mail-qk2-f9.google.com [74.125.230.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDAAE606A323
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 18:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDAAE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVj1bv40
Received: by mail-qk2-f9.google.com with SMTP id af79cd13be357-934956d1044so81221485a.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 10:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531437; x=1798136237; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G/Xd+EoyEKaP4YuvW+ITTsFbhINf51GSV8wQUG8evXg=;
        b=oVj1bv40yKfy9ZdGa26kMhcG9pmWncisrT+tqxfx8NifsBizRuQxVnRNKva9Qc3TjJ
         4iU2DnVXy3BUrz3SMUp3kK/bQhEwu8dcZ16VBOv6HGqPChNbt0JQ2QztaR2cGGjIV7Ql
         dwL8Y69wtZdo3s8nHVudkBES2+aHwiLNHeuLvzy55njAiBBhCCgfAwZX1xR7aQQ5f9GY
         dMsKDT8PH9nhHC8IoOxKLXlzIDPo7Gfz2mMLN5R0DudqVSJcPsrMC6jlRyTKeAsPkkHv
         m41ENaa04L+T/sCA3aEp1GH7laR/lvzeyla1OQUaCT28z9lgJtk8TLIyFLsDQ/kU2bUS
         G3ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531437; x=1798136237;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G/Xd+EoyEKaP4YuvW+ITTsFbhINf51GSV8wQUG8evXg=;
        b=xFbtMHUjSMYOQUTN3AZ74AARzT0XJ+jfLxhxpr5WHhHAQj4cybTcpYv4xiyGbdENr4
         Qd1YS5hOfyX5bKxUEUDEF4DTPH7j/FqI1ovDlQb3hxropWN3Ey5mL/6AxKxM/n/AGobr
         EpM6I8QdU493kAMcHO1VdpWesr1yhAx2MDeYh2P+GoedcTKDhy6r4tm9WXNQ4CkoV0U+
         V9mNuYxIQu3ZoRuVRqbhZ6OFU0jDodJkKiAeA0qoJgsjbDpEMH2061XYP7FQtHpwnV7E
         WLa2gI+KRoLs0obbk2BtfPNF2nvD+UEGDjA5ZUpL1oqUow7mhaV9p5ck7XcpQQIzNYGm
         qO8A==
X-Gm-Message-State: AB4q+uE9ClPwcuapIkuwZbKBNuPH5wY8RF+NtX71dkloiiIhoXimnj89
	B9i4lZHRXRQrIZR3oj4H3hWHLz5Ltg6froTNV6QQSJ0ruNYeaQqkhuVYmViS4RFXPtw=
X-Gm-Gg: AZFdTZfIKv7JY0tReynVfV4DPFqRkLs3HksSa6aXEgLd1XMoUjp1RjIptSzNrWzKQvu
	hQoOYIaPHqb55pPM6pQ0IdOnq7SpDoC7j71E4QfKr0h2pIdO2GI2ZhpZtLytNGLz7LwpJBcp2PC
	88HZ2Me3oFxgKJUUC9uAJxTwrZog74zBNupq/o/eApTUn27db1vbZEJlL1+J2nSxfTGM6pNzJl5
	zEb3Zx9Dds2wRX8fRpBSC5SDf6f488gmgIDKwOf2v4vEK+UgNZjLoFCusTDGNgY2OfFAF4qnbsg
	J+ekm21pkp8fxh5w9SEosxFzLB5DvLD+zNEPBnDDg4r+8QbCKtZaxwRDP7wCXyHURXbazEGQmw6
	1locSmRz92SH9/FA+KuQVRfCnEOeoIBHpJ4X/q9RRg4pb4RntQYIfSlemgr7xVZSu5ZYaFWlydD
	UnWFfvVBZWGzw54ViWn5H3WFIfVNc2X1Y0UV7ZhK9LBBxrzpfADXXGtHFU2tRNdobaxveohC4PH
	+94wy4L5ofyPwdnST4ozE7iTicpSBWsPo2RIvmJk5bfqW+wKMv37u5pilZ9fYPnKwukYFyZ0vIi
	mnPoP64F2afeO1gCtg3MLn2nMU253dZNqzV4T9o0lLtMxb9CAoViNeTxNMl9Wua2ggbLU2Jvzqj
	KuFiMq2KUwYS4cTMdi+RDKG3zS//pcLbMis+AYjLDTfDqIvV2ZhvU6i0uRpwpx7KPhsbojjwpz1
	84Oes=
X-Received: by 2002:a05:620a:a902:b0:945:dd80:75d7 with SMTP id af79cd13be357-94f120f3388mr397819085a.41.1797531436869;
        Thu, 17 Dec 2026 10:17:16 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:52::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm467034685a.4.2026.12.17.10.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:15 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 02/36] selftests/bpf: Exchange a task kptr with the atomic instruction
Date: Thu, 17 Dec 2026 19:17:14 +0100
Message-ID: <20261217181714.4065116-4-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275763@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <c0add5f483eac3e541c8e60639cd85cef77a57e7.1797527075.git.memxor@gmail.com> <sashiko-outbox-275763@kernel.org>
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

On Thu Dec 17, 2026 at 6:25 PM CET, sashiko-bot wrote:
> [...]
> Disabling hidden slots for non-call instructions in bpf_pad_note_acquire(),
> matching bpf_pad_note_release(), would close this.

Yes. This is the problem from the report on patch 1, see my reply there.
v2 does this, and adds a test that reaches one exchange instruction with
a kptr field on one path and a u64 on another.

> [...]
