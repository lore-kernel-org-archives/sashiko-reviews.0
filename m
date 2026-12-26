Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283804;
	b=lIz71zteUkbkAwmlpK2FMliKnLQM3VWce3kMCPx0f5o0yqvAKhzDViITtbrhhWcqoI/S
	 LEj5ZcUX00dgQGSHZfsLMoBdhgXtQNCMurZRwlNpGXzeD7ZOV+0dvNN0WSXbbyxx3ormc
	 jmxg9nrOnUnMJ5mUNK3tVdxTv0BuoG8w6kUVwBSJos1xOy1wrn6MOV1jvPyrx3LXeLqvh
	 5ety84+Cf6Ky6paVKHpR1jMvGDxJ1PJvdz6NW1dz4beysi11VD8cesTdhBLGLEU5W6BTZ
	 /7/YdE3IHDcUC9CZ6RUNfeMzFVjXp5enJPy3I467yq3Un2rVnPUjsfraa//Qh7ZuGMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283804;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xy3/4KKwCtpWcS6e21q3xEj3oSO+cNCy3yKodFdfpW8=;
	b=LQr4owForctuchUcCauU/l6597hq6salfgHwKssa+sUZsAEigbmPJv6WNI4bL+Vpg1o1
	 hW+eNpzYj2Ahjd7BvBnvlZpPSQXFP31PWsx2bzm6kPLdy+OqS9RUq6ZGuaAnFol4/P3aY
	 qY+040wyFLsdfRUHTWUP4mxddF21lB2+M1uJWGX+m+rASvX2MN3M9gwpxM9TmXPOY81Tj
	 2fyM9Hspx3ZV1dsfkYu0ycuEV8SOoQEmHDZZjpKqk0PFrzb6p2ZbnisBAM0n8n25vI21/
	 0SFUXuCLtEhWNSyqfY85BlS49lEjefBdHcB3u1J+M/yiPUOZ3OFtkFZLOfRk41/H2fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="CS2/q4VT";
	arc=none smtp.remote-ip=95.215.58.14
Received: from out-14.mta1.migadu.com (out-14.mta1.migadu.com [95.215.58.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AA6606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 11:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7AA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CS2/q4VT
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ZciY8N7tAmIXuT7Rqs58sUXcC++JDJKbtPZD5wKNFiE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798283801; v=1; x=1798888601;
 b=CS2/q4VTla3KVGTUzirsQGwVNtpYYQyyDEj/ER8VIZm85vpIw7MSRXrUcYOBfa83uWYBeSoF
 yzhghXSIvyGj1mkgYmy0M840CuDFlrDVW0D4JOIUIYsHvlrzf7zy6Ag3ihVk/mhXXN14aZdjzWg
 +SRCjbZT3OJR65j10t8A/HJc=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1bf54b1c5ba62191;
	Sat, 26 Dec 2026 11:16:41 +0000
X-Mizu-Trace-ID: 1bf54b1c5ba62191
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
Subject: Re: [PATCH v2 2/5] objtool/klp: Find ftrace call sites in __patchable_function_entries
Date: Sat, 26 Dec 2026 03:16:26 -0800
Message-ID: <20261226111626.187966-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-280516@kernel.org>
References: <sashiko-outbox-280516@kernel.org>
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

On Sun, Dec 20, 2026 at 04:14:13PM +0000, sashiko-bot@kernel.org wrote:
> Should this loop be skipped when ARCH_HAS_PREFIX_SYMBOLS is defined?

Yes.  On x86, __patchable_function_entries is used for CALL_PADDING,
while ftrace call sites are recorded in __mcount_loc.

The PFE entries point to the padding before the function symbols,
so the loop can only mark __pfx_ or __cfi_ symbols as traceable.
These symbols are excluded from correlation by is_prefix_func(),
so this doesn't cause a notrace function to be treated as traceable.

Still, there's no reason to scan these sections on x86.  v3 skips
the loop when ARCH_HAS_PREFIX_SYMBOLS is defined, consistent with
read_pfe_offset().

> Can calling read_pfe_offset() unconditionally on both e.orig and e.patched
> fail on objects whose __patchable_function_entries sections contain only
> orphan entries without function symbols (such as removed weak functions)?

Yes.  I reproduced it on arm64 with an object whose only PFE entry
points into a section without a function symbol.  A patch that only
adds a function fails with:

  orig.o: error: objtool: can't find __patchable_function_entries offset

v1 didn't hit this, since it read only the patched object.  Your second
case fails in v1 too, on the patched object.

In v3, orphan entries no longer cause a failure.  The first two cases
pass.  The third one, changing a notrace function, now fails with
"no ftrace call site, can't patch", as it can't be redirected.

To do this, v3 drops the "can't find __patchable_function_entries
offset" error.  An entry without a function symbol can't be told apart
from one with an unknown PFE layout, and arm64 only uses the layouts
which klp diff handles.  With an unknown layout, changed functions would
still be rejected, but the entry of a new function would be dropped.

v3 adds tests for your three cases.

Thanks,
George
