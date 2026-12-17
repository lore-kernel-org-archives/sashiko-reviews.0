Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521006;
	b=PpQO36FAcUUOxYH8pgMVTJNj9KM27lY1OdksPBG0xGaK5nYr+c0JAzrjQ4zHLMu+lGrs
	 S9LA5eCi0TEm0TjixDpgd2POQ2YYySxQWFSYdXsE+55tzGGzOYYzmD6TVhuSyPhztM2zx
	 YmK0z9HBYvYPGdQPRoYF4Ht9q3DeuF8AZoYZCftWnmcVKI7XfYz7tB4v2NvMpD5kxzFL2
	 8BzOKq0ELukjhCRYZ5V0Q5C6BS68mHRZpx8N3vLmuST+BmutluKPD3QKYENihF549K8mK
	 xN4SQBr31LTO9fJfQdUgQ0DrFRiNk5Vg2VUunQ6pM8jyM2t5LMyUh4xpu3y9i5bSuVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521006;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Le4utj/RVdXALvJYEmGL8qT43o+ne8IN3xYkt1/txAk=;
	b=N0Cf5y+bi6FawnjIH4sYVjVyUJvBgI54JnGfWjJ3snqB0MepAqC3IKypuFG7Bh7nDLJ9
	 9Y33bPsoPRvYaD7ivLja08DPedAmDO4pEpJf19LWq5MDF3N5qHcx9WQA3EekG31eVSf4T
	 cxr0gqMe9HVZmzqeyYwwB3QPdk+MELuFdPdj7IlIh34r0be1PbJCQAHkY4kCPa7kTA0fH
	 q+nDBgUWbuqVL6guqwaQ1L9a0b11CTTaF3i/V1JO18MywbDXcR2PpzlgAc/k2fbG11arO
	 r8HDt0lodm/SGWZvrApdfxje6mP0zO7Y8k5S6w4KVODDSogK417hWTPdcoDcxjAomCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uAWmXh+g;
	arc=none smtp.remote-ip=95.215.58.10
Received: from mta1.migadu.com (out-10.mta1.migadu.com [95.215.58.10])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDEA606A31D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 15:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDDEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uAWmXh+g
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=H6QmICsknZXHe4XyHw9G1ICe+YtpkMjQZlzE9HBaiT8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797521002; v=1; x=1798125802;
 b=uAWmXh+gqGia960T9B+AxDsPxPvv+ahXNMxNL+odM8uPp26JOgFbKAZnRMXTMFe2FQU4nsmY
 lL+cB0sWDv9FQSv7WesUUfMWJFYJEbjoRz0QyqH32GhIgXvIAoSTyfEbXweBxifMixWUZf8ntKc
 2PjVaMzDtStlDKM31rVM4qVQ=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 631d52429e123994;
	Thu, 17 Dec 2026 15:23:22 +0000
X-Mizu-Trace-ID: 631d52429e123994
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: jpoimboe@kernel.org,
	puranjay@kernel.org,
	peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	mbenes@kernel.org,
	guodongtai@kylinos.cn,
	live-patching@vger.kernel.org
Subject: Re: [PATCH] objtool/klp: Find ftrace call sites in __patchable_function_entries
Date: Thu, 17 Dec 2026 07:23:12 -0800
Message-ID: <20261217152312.63918-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-269905@kernel.org>
References: <sashiko-outbox-269905@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 03:12:08AM +0000, sashiko-bot@kernel.org wrote:
> - [Medium] objtool/klp: mark_traceable_functions() breaks mixed arm64
>   BTI PFE offsets
> - [Medium] objtool/klp: validate_traceable_functions() uses patched
>   pfe_offset on orig

I've reproduced both issues on arm64 with Clang 22 and am working on
fixes for v2.

With BTI enabled, the caller's PFE offset was +4 and the static
helper's was 0.  Subtracting 4 from both entries caused klp diff to
reject the helper.

With CALL_OPS, marking the only function notrace left the patched
object without any PFE entries.  klp diff then used an offset of 0
for the original object and missed the entry 8 bytes before the
function.

Thanks,
George
