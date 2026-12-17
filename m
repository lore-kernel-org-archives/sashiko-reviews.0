Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531993;
	b=Kvb3SZ3A7eSLtqb+Lxtj4B4Q3EUrfMYToN6NUuZT3QScWL0xf5qlIe5z/5B8Rxs2/Lrz
	 iufEfAYli5dxKqB16kr8pCYLMW+R0gxDqFLTuMXc9ja76kIrGLlzqXe8OL+xCQNBsIGkG
	 clR5TqUESGO0OojWSdfI5NfujRTByyOwTyhgIRZX5tnvsbwHwFE9LFZEug/u4QdaL1RjD
	 Izx51kj+Dc6h1rTlL1RbuRAhgUGkHTT5ePz/Kh6wupPpVE4JdBEsLnZ1PUHR+1YCOgLV1
	 cCY7VOAjCil4RmjvEw4lUXD+S2QJBxDfwSnuEY9qcECaTOc4wwkdnTjuCuXkTpy0rew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=cJDDhLCamM9aKrMQ+fbfIBx8TiCfewyWfXK47yevv9I=;
	b=fu2SJJgDUpBSWcZyyd9DgAwbtK3jTVJs0EuNncP9XCc37+VSqo4V6mXfgiRmOrCZrQ4J
	 C8J/ztnUGXcu69/fVBTQNfu0vr1Ebu+8L4O956MRtHnxyaE8tYubYC5YDx+YOmfBwn+I4
	 nant70ei3qgFpFXn4bgrZtCpIn4L2kkczb9y0GZCe+MON1h3R547b7llvRRB0DxkuSdQ9
	 4Y1LiTFA3rqKz6LI8Hz89RLRwJVFIUQYlq3mKzqZ5BKHtd2IRqeh1PbOFBCo6cC8WNFgP
	 3ieiFORsuu+nORONlUl+1uapp19+qTHAhefbEZVVaAlnbmzOsFcOU5++XA7RWF+mHiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0TzsD+m0;
	arc=none smtp.remote-ip=74.125.230.194
Received: from mail-qk2-f2.google.com (mail-qk2-f2.google.com [74.125.230.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8E9606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 18:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC8E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0TzsD+m0
Received: by mail-qk2-f2.google.com with SMTP id d75a77b69052e-55b9d2bdd88so6737321cf.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 10:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531992; x=1798136792; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cJDDhLCamM9aKrMQ+fbfIBx8TiCfewyWfXK47yevv9I=;
        b=0TzsD+m0QvSzBgtc3WWMKXmPfVhuXFdgcgl7PQYJt12OCUkgwnHayHtTiH6whV2YBN
         H7Ifgp4LsYz93bqUKmNZYNeaX3zKLsMMvD1YI+dEcJysrWprG1CsFq+4IVsKVDkVswYH
         O4JHmRPho4eVgmF+2UQ6IhBWXNV2o8rz+iaF8e8kqCgEAffNtXEouoMVbHJBVMDbKbxK
         Oj0awPFHImWAIWgj/sMdGhYyUqrET7JEdtfYlv3ZlK1lHA0yJ9KZk1nEUlE78kV35Ci3
         MXSq3NncpNM9inD+/Deh+aRAoORcXY2NpRABJt7UsYU/jBgmwgoUWO3meUSauxl8YCDp
         Vv8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531992; x=1798136792;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJDDhLCamM9aKrMQ+fbfIBx8TiCfewyWfXK47yevv9I=;
        b=Fo+jCd4jYRjOdcTWgrLNkGw9otiyHwh7ScnNQTTmSMbXwE2+AYRRvT+zyrwmBgWb6G
         4Aov2CigUk5yFHmiWfrbACS2A1wRpPWgj5DCEMXloHALIYxLMXAKyew18MLB5I9RcDVO
         dR1KmX8NNxc59b8s6rcHhSBLu7RtnadEoWuo0gmEDmjVxAyUyuOVoEU++1mSHasuylt3
         Ad0pjv2Q+zIljtnmqYpFRCz45HS86XaDgCMEOzvyxIBarh7gUFlbimnveZCID6haD0iv
         RNhcV0u7vfmXEgAw4p2PSDj2MwafAUC7V8y19tmysggmzqv9ll5OyfGhJIlb2iqiHTq0
         bVcA==
X-Gm-Message-State: AB4q+uFW9/UQCvamVl/ZgrZ+Y9g78hbg9Q7R4uTm6jhBWWBy7DRWL7oS
	ibIwvuWr2ydgV7lZC0ardbicZaWV0K9RRUjMgr96mSYt5Cwk8QMXR+M1zrMLVj46jrY=
X-Gm-Gg: AZFdTZfy45+ncMb0fyEIoOzunq4AlGMldD13wvtJoPkHN90NMR+YRBox1coId22gPxP
	0SWNz5dDB+Qzu+6XWjlWQ3UPVjrLA3upz9UBiIFlenmbSJajO4km73Rrjl0stjNl6HrPBKvJ5Bk
	ijB04JCvsBBQ6w4Pg553BJQA1OR9b3fprEGd5787xLER2mNubDIylUXEnA9o/fNauzRyL5D7437
	z4nYVgu9VLYJERjtrrQ27rXvjgg/vA9OIax10AlKYX42nryZURsF5ME2HlIizKdN3RYbJZi29ha
	eJLGygvvEvvyvDjEbC89UgidrlGCRXKsI02BegI9DgvuvbBTo6Yly6i464Mj2pAyxXEUQPYiJm3
	CCynu373AXJYuPLuTsC6V9gRKUIBc0ER5urxm6XgoLjaa/kTIKDbA1v7JsGYx1GtugpZQ3+6k5t
	ljZXLQ6DIhRn1CVVjxfddpanFqVIN4iUGSbXZjU3byarKEqAFgKsHaQcyOiZ+f+4rZ8qny76MWB
	//+nbPUjxNirMer02/6O8qtyE1gsXK3lR23cH5w9vRCrEEM68dAAj7pYLAqvTS4dDZL1FFEDYK2
	P4gky1lJe8xtHmDuqYLPiWt1P//QoWZTieMFp22oD2aA/E81CaYOkF3ehqd7oSLZxQNVxV2UqXR
	lIrarDuI6Ew83bzOKgGitGAaJmhSFzF/TeEjmEf4oR/yG4BaTpzFh1VZ+2E/irVUEDaIpqOeltQ
	EnqMs=
X-Received: by 2002:a05:622a:2443:b0:55c:9bad:2c21 with SMTP id d75a77b69052e-56050b17576mr43544031cf.74.1797531991941;
        Thu, 17 Dec 2026 10:26:31 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:45::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dffdsm51493401cf.14.2026.12.17.10.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:26:31 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 36/36] selftests/bpf: Test async fields in typed arenas
Date: Thu, 17 Dec 2026 19:26:30 +0100
Message-ID: <20261217182630.306128-9-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275799@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <7a922405a0576bc769aeafe932cbcf0cc50b6eeb.1797527076.git.memxor@gmail.com> <sashiko-outbox-275799@kernel.org>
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

On Thu Dec 17, 2026 at 6:41 PM CET, sashiko-bot wrote:
> [...]
> Can check_arena_released() underflow map_id - 1 and stall for 5 seconds
> when map_id() fails?

Only after map_id() has failed, which already fails the test, and it
does not fail for a map that the skeleton just created. I will leave
this as it is.

> [...]
> Can test_async_callbacks() observe a stale ~0ULL in timer_key or wq_key
> after poll_until() sees timer_fired and wq_fired become non-zero?

In theory, on arm64. In v2 the poll also waits for the three keys to
read 0, so the assertions after it cannot see the old value.

> [...]
