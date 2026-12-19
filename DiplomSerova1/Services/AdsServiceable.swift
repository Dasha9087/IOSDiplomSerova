import Foundation

protocol CatalogAdsServiceable {
    func resetPagination()

    func fetchNextAds(
        limit: Int,
        completion: @escaping (Result<[Ad], NetworkError>) -> Void
    )
}

protocol CreateAdServiceable {
    func createAd(
        title: String,
        description: String,
        price: Int,
        category: String,
        city: String,
        userId: String,
        completion: @escaping (Result<Void, NetworkError>) -> Void
    )
}

protocol MyAdsServiceable {
    func deleteAd(
        adId: String,
        userId: String,
        completion: @escaping (Result<Void, NetworkError>) -> Void
    )

    func fetchMyAds(
        userId: String,
        completion: @escaping (Result<[Ad], NetworkError>) -> Void
    )
}

protocol FavoritesServiceable {
    func fetchFavorites(
        userId: String,
        completion: @escaping (Result<[Ad], NetworkError>) -> Void
    )

    func addFavorite(
        _ ad: Ad,
        userId: String,
        completion: @escaping (Result<Void, NetworkError>) -> Void
    )

    func removeFavorite(
        adId: String,
        userId: String,
        completion: @escaping (Result<Void, NetworkError>) -> Void
    )
}

// Общий протокол пока оставляем,
// чтобы не ломать существующие зависимости проекта.
protocol AdsServiceable:
    CatalogAdsServiceable,
    CreateAdServiceable,
    MyAdsServiceable,
    FavoritesServiceable {}
