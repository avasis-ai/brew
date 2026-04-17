# typed: strict
# frozen_string_literal: true

module Cachable
  extend T::Generic

  # Sorbet type members are mutable by design and cannot be frozen.
  # rubocop:disable Style/MutableConstant
  CacheKey = type_member
  CacheValue = type_member
  # rubocop:enable Style/MutableConstant

  sig { returns(T::Hash[CacheKey, CacheValue]) }
  def cache
    @cache ||= T.let({}, T.nilable(T::Hash[CacheKey, CacheValue]))
  end

  sig { void }
  def clear_cache
    cache.clear
  end
end
