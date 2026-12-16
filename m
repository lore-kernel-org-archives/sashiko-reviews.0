Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438588;
	b=3nWYZRyyKG+TA6pqpsW4tq4agdQt3Szz0MVm4e+PCpMx356Th93ZjTnMC5FQoB9louuH
	 c2Y0WPjbf0ezWQ1HVz6cjPBry6gENldOVoi57qNn8eNrnTsx2TM93ws0jKWXHTI/vUJ0O
	 8ZPl5b9csxWLxvSKju7pa3nmgAmkA1nSNlJJ7aQehOUzPfBoamEeAc4GXHZS5BU0dbV1t
	 rb9cXhRTll3L5UwZMnLxizYgd/jxk+SB7U5b4I16g9cIH8RQZVDGLEu+FrSDLyG+7Hpe/
	 WzocC9p+DLAhZsuxnfg+Mzimb/1K+v56o2/XZ0SEVS1S5Tr41bXRI/FomlLnW5FaNdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438588;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ejqz0KnNLoCOI1vkJk81po/PwZNzep7eCjjnEg5HB84=;
	b=ock3+EWN2y/lvBTjkSEwGHEsKkW4I2Nqi1WsEpRGnX4DTnGzT4A7w1EZZtDuSuSrAqWu
	 TVQXF25Fboh3DudshZZYOhbBFQlRv229Wg86JQ99Lv94JJ+1VqgjNXPT5mCSWAtLa2e4R
	 meIvFQjdSxEMNt5TR++AXAGHO9VrWhXOn4AOj9Bj7HgYuWfOEgH9tRK8nuCY2tGCUtV72
	 oLAzztIx5i2+VMCPIeuU7o0UNkDFb8tQGMVoc+zYIImbAjhDjcciC9RdvEEx/Y50W3IQ9
	 EFJJwAJpRofe8/lR9qK4K8HG9npXbwFpd5ZZr8g1jxd17a9s3x0vL6kb5/k1PjxuTzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lW2WJB4K;
	arc=none smtp.remote-ip=91.218.175.91
Received: from mta0.migadu.com (out-91.mta0.migadu.com [91.218.175.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5C4606A33A
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 16:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D5C4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lW2WJB4K
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ejqz0KnNLoCOI1vkJk81po/PwZNzep7eCjjnEg5HB84=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797438586; v=1; x=1798043386;
 b=lW2WJB4KnYPNsdIW5OrfZgyvgfujQ2Aa1XoISD0M5wj5jA+WQew6N2w+/T8Cbb0dZtsl7kEE
 epEP0Qdx19kqJXWzxVbPrbD7etYtbiZd2rYLJzcp6aKrw3be7XlVgpVJZyztliPfQgd2O+cuiVH
 eN5Ts6hTOAe+Oy3GK7sIpnzg=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by mta10.migadu.com with ESMTPS id 96a5d85bdc325305;
	Wed, 16 Dec 2026 16:29:45 +0000
X-Mizu-Trace-ID: 96a5d85bdc325305
X-Migadu-Flow: FLOW_OUT
From: Andrea Cervesato <andrea.cervesato@linux.dev>
To: aambrozewicz@nvidia.com
Cc: lee@kernel.org,
	pavel@kernel.org,
	i@rong.moe,
	jye836@gmail.com,
	W_Armin@gmx.de,
	david.lee@trailofbits.com,
	dominik.czarnota@trailofbits.com,
	griffin@kroah.com,
	hansg@kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	corentin.chary@gmail.com,
	luke@ljones.dev,
	denis.benato@linux.dev,
	ilpo.jarvinen@linux.intel.com,
	linux-leds@vger.kernel.org,
	linux-input@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/5] leds: trigger: Do not attach a trigger to an LED being unregistered
Date: Wed, 16 Dec 2026 17:29:43 +0100
Message-ID: <20261216162943.174482-1-andrea.cervesato@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261215-leds-unregister-v3-2-aambrozewicz@nvidia.com>
References: <20261215-leds-unregister-v3-2-aambrozewicz@nvidia.com>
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

On Tue, Dec 15, 2026 at 10:56:36AM +0100, Adrian Ambrozewicz wrote:
> Registering a trigger can attach it to an LED on leds_list with a
> matching default. led_classdev_unregister() removes the LED's trigger
> before taking it off leds_list, so a trigger registered in between stays
> attached to the freed LED.

I hit the same race independently with a small test module.

With the whole v3 series applied on for-leds-next 0e99ba6ce299 the
trigger is no longer attached and no KASAN report is seen.

Tested-by: Andrea Cervesato <andrea.cervesato@linux.dev>
