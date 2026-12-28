Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461650;
	b=Li5R2FX417/hJgXmroOq/cvVdDWImNtkjqzn4CAdV15dQCc0rvx+5YI//WQoJT3UQFqv
	 Rr5Y/b70Lw17xkL7XUqZlRlMu3Y4HsAIkWuGs3U0rK0tDtsf9tZAdpLnnI04XY25ZxMQB
	 /iQItBCdI36K65ZENW6quVndIS2rLNoZ3S/keVFjIOO7dKgVysQ/5pfhTuGoD5y/hm1Nn
	 /dIOFmPi2fTnUJNeGN86guZ2/DZ5Rf+Cu9txnNfkIm5To4VyryuuWXJWfjR3TIK5FZ87Y
	 kKn1dQgCbk5A0+3GTTeCJydUj0Qu7Tr3lOoPn5FaEVk+xUXK6YCwRzCL/dNRYiXAh7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461650;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xkNg3qVbrUdKCaIR2DcCJ4uEcPmiT4cQjdkGa1sP1Kc=;
	b=J7kREP0XbRIOXV+gD8J7xZJbxLcva1hvKCNaBi/v8c7Q2dmZ6H6aSUq05v+Zbfr8uaAv
	 ru4mCxyZCq413IdV4AW8UwtVzZNZB0axnresb1/wh2o2dTfEU4pITe/FH9I0KggidGaca
	 YmzDspcoHZ1MoUdE1J6XT7zQEObHo7GybIEiK60Jhm+lHxwwEbWUU07nuJoXwx4+Sg54s
	 jATqipAgszpAVk1Xe8wL44epgd0PcTKXWeA3N668Vjec3NNExVqRy8WnzpHcbg2Vy8QDP
	 55Jpl4OX+9ONA4f6WtjQ3+B1UC/OUH+VBcvcFGSRN0UIvEN4o62H/ovJzv24COKQi+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YN3ZwcUE;
	arc=none smtp.remote-ip=95.215.58.87
Received: from out-87.mta1.migadu.com (out-87.mta1.migadu.com [95.215.58.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05180606A682
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 12:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05180606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YN3ZwcUE
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=1eBZv2HkwYkg/KMUPA6RLRqmdhQ25e2wzbe+3fhebB4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798461646; v=1; x=1799066446;
 b=YN3ZwcUEql/P72Eam6UeS1HoYWQ8LJ64c7+mRVtM9Xv+0CsA7h8h6vq4GCn2gv6+RkGEYK6U
 fa9lzAt3YZ/Mf465iWJJFN1WBsaG4dRBDQKCdK32eHj8W+ItvUSUp0En/pbF3QR+cQsZypGk1l6
 YnUOllsQCMqvi4Q8+t+0/U70=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 8ef58e2f12280c9c;
	Mon, 28 Dec 2026 12:40:46 +0000
X-Mizu-Trace-ID: 8ef58e2f12280c9c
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
Subject: Re: [PATCH v3 2/6] objtool/klp: Find ftrace call sites in __patchable_function_entries
Date: Mon, 28 Dec 2026 04:40:31 -0800
Message-ID: <20261228124031.92129-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-288928@kernel.org>
References: <sashiko-outbox-288928@kernel.org>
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

On Sat, Dec 26, 2026 at 12:20:21PM +0000, sashiko-bot@kernel.org wrote:
> Can a non-R_NONE relocation to an undefined symbol still match an undefined
> STT_FUNC here and set elf->pfe_offset to 0?

Yes.  I reproduced it with a hand-written PFE entry which refers to a
local label in a discarded COMDAT section.  ld.lld -r keeps
R_AARCH64_ABS64 and sets the symbol to 0.  With the CALL_OPS layout and
an undefined STT_FUNC symbol in the object, read_pfe_offset() then finds
0 instead of -8.

If this happens in the original object, klp diff rejects a changed
function:

  error: objtool: target: no ftrace call site, can't patch

If it happens in the patched object, klp diff can silently drop the
CALL_OPS prefix and the PFE entry of a cloned function.

I couldn't trigger it with compiler-generated entries.  Clang's entries
refer to the section symbol, and are discarded together with the
function.

I'll skip relocations which are R_NONE or refer to an undefined symbol
in all three places, including convert_pfe_reloc().

> Does create_fake_symbols() fail on arm64 when a __patchable_function_entries
> section in e.patched starts with an R_NONE relocation?

Yes, I reproduced this one too, again only with a hand-written entry.

It isn't specific to PFE sections, so I'll fix it in a separate patch.
I'll use the first non-R_NONE relocation to infer the entry size, and
skip the section if all relocations are R_NONE.

I'll include both fixes in v4, along with regression tests.

Thanks,
George
